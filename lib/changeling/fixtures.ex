defmodule Changeling.Fixtures do
  @moduledoc """
  The parts that a registry builds its repositories from. `use
  Changeling.Registry` imports these functions.

  `repository/1` returns a repository that a client accepts. A registry
  replaces the part that it changes.
  """

  alias Changeling.{Keys, Messages, Registries, Repository}

  @paths %{
    names: "names",
    versions: "versions",
    package: "packages/ecto",
    policy: "policies/prod"
  }

  defdelegate key(name, opts \\ []), to: Messages
  defdelegate signature(name, kind, payload, algorithm \\ nil), to: Messages
  defdelegate payload(resource, fields \\ []), to: Messages
  defdelegate freshness_message(expires, payload_hash), to: Messages
  defdelegate key_id(name), to: Keys
  defdelegate compressed_public_key(name), to: Keys, as: :compressed_public_der

  @doc """
  A repository that a client accepts, with the given fields replaced. See
  `Changeling.Repository` for the fields.
  """
  def repository(overrides \\ []) do
    struct!(
      %Repository{
        intermediate: intermediate_key_list(),
        signing: signing_key_list(),
        files: registry_files(),
        freshness: &freshness_header/2
      },
      overrides
    )
  end

  @doc "A repository that a client accepts, with another `names` file."
  def with_names(body, overrides \\ []) do
    repository([files: Map.put(registry_files(), "names", body)] ++ overrides)
  end

  @doc "The time at which the server built the registries, in Unix seconds."
  def now, do: Registries.started_at()

  @doc "A number of days in seconds."
  def days(count), do: count * 86_400

  def gzip(binary), do: :zlib.gzip(binary)

  @doc "256 zero bytes, the value of field 2 of `Signed` in a repository with root keys."
  def zero_rsa_signature, do: <<0::2048>>

  @doc """
  The body of `keys/intermediate`. The options are `:version`, `:expires_at`,
  `:keys`, `:root_keys`, `:min_signing_keys_version`, `:signers`,
  `:other_signatures` and `:prefix`.
  `:other_signatures` are `Signature` messages that come before the entries of
  the signers.
  """
  def intermediate_key_list(opts \\ []) do
    payload =
      Messages.intermediate_keys(
        Keyword.get(opts, :version, 1),
        Keyword.get(opts, :expires_at, now() + days(365)),
        Keyword.get(opts, :keys, [key("intermediate-1")]),
        Keyword.get(opts, :root_keys, [key("root-1"), key("root-2")]),
        Keyword.get(opts, :min_signing_keys_version)
      )

    sign_key_list(payload, :intermediate_keys, ["root-1", "root-2"], opts)
  end

  @doc """
  The body of `keys/signing`. The options are `:version`, `:expires_at`,
  `:keys`, `:freshness_keys`, `:signers`, `:other_signatures` and `:prefix`.
  """
  def signing_key_list(opts \\ []) do
    payload =
      Messages.signing_keys(
        Keyword.get(opts, :version, 1),
        Keyword.get(opts, :expires_at, now() + days(30)),
        Keyword.get(opts, :keys, [key("signing-1")]),
        Keyword.get(opts, :freshness_keys, freshness_keys())
      )

    sign_key_list(payload, :signing_keys, ["intermediate-1"], opts)
  end

  defp sign_key_list(payload, kind, default_signers, opts) do
    prefix = Keyword.get(opts, :prefix, kind)
    signers = Keyword.get(opts, :signers, default_signers)
    signatures = Enum.map(signers, &signature(&1, prefix, payload))
    gzip(Messages.signed_keys(payload, Keyword.get(opts, :other_signatures, []) ++ signatures))
  end

  @doc "The freshness keys of the signing key list: one active and one revoked."
  def freshness_keys, do: [key("freshness-1"), key("freshness-2", status: :revoked)]

  @doc """
  A revoked key of an algorithm that the specification doesn't define, with a
  public key of `size` bytes. It makes a key list larger and changes nothing
  else.
  """
  def padding_key(size) do
    %Changeling.Proto.Signed.Key{
      algorithm: 1000,
      public_key: :binary.copy(<<0>>, size),
      status: :KEY_REVOKED
    }
  end

  @doc "Signing keys that aren't usable, as `{name, key}`."
  def unusable_signing_keys do
    [
      {"signing-no-algorithm", [algorithm: nil]},
      {"signing-algorithm-unspecified", [algorithm: 0]},
      {"signing-algorithm-unknown", [algorithm: 3]},
      {"signing-no-status", [status: nil]},
      {"signing-status-unspecified", [status: 0]},
      {"signing-status-unknown", [status: 4]},
      {"signing-retiring", [status: :retiring]},
      {"signing-2", [status: :revoked]}
    ]
    |> Enum.map(fn {name, opts} -> {name, key(name, opts)} end)
  end

  @doc "The body of the registry file of `resource`, signed by the keys `signers`."
  def registry_file(resource, signers \\ ["signing-1"]) do
    signed_file(resource, payload(resource), signers)
  end

  @doc "The body of a registry file of `resource` with the given encoded payload."
  def signed_file(resource, payload, signers \\ ["signing-1"]) do
    gzip(Messages.signed(payload, Enum.map(signers, &signature(&1, resource, payload))))
  end

  @doc "The registry files of a repository by path, signed by the keys `signers`."
  def registry_files(signers \\ ["signing-1"]) do
    Map.new(@paths, fn {resource, path} -> {path, registry_file(resource, signers)} end)
  end

  @doc "The body of a `names` file with the given `Signature` messages."
  def names_file(signatures, rsa_signature \\ nil) do
    gzip(Messages.signed(payload(:names), signatures, rsa_signature))
  end

  @doc """
  The value of an `x-hex-freshness` header with one entry by freshness-1 that
  expires in 24 hours. This is the header of `repository/1`.
  """
  def freshness_header(payload_hash, now) do
    freshness_entry("freshness-1", now + days(1), payload_hash)
  end

  @doc "The value of an `x-hex-freshness` header with the given entries."
  def freshness_header(entries), do: Enum.join(entries, ", ")

  @doc "An entry of an `x-hex-freshness` header by the key `name`."
  def freshness_entry(name, expires, payload_hash) do
    freshness_parameters(expires, key_id(name), freshness_signature(name, expires, payload_hash))
  end

  @doc "The signature of a freshness entry by the key `name`, as a binary."
  def freshness_signature(name, expires, payload_hash) do
    signature(name, :freshness, freshness_message(expires, payload_hash)).signature
  end

  @doc """
  An entry of an `x-hex-freshness` header with the given parameter values.
  `key_id` and `signature` are binaries.
  """
  defdelegate freshness_parameters(expires, key_id, signature), to: Messages, as: :freshness_entry
end
