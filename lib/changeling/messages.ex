defmodule Changeling.Messages do
  @moduledoc """
  Builds and signs the messages of the registry. The message modules in
  `Changeling.Proto` are generated from the schemas of the specification.
  """

  alias Changeling.Keys
  alias Changeling.Proto.{Names, Package, Signed, Versions}

  @prefixes %{
    names: "hex-registry-names\n",
    versions: "hex-registry-versions\n",
    package: "hex-registry-package\n",
    policy: "hex-registry-policy\n",
    signing_keys: "hex-registry-signing-keys\n",
    intermediate_keys: "hex-registry-intermediate-keys\n",
    freshness: "hex-registry-freshness\n"
  }

  @statuses %{active: :KEY_ACTIVE, retiring: :KEY_RETIRING, revoked: :KEY_REVOKED}

  @repository "changeling"

  @doc "The name of the repository in every registry file."
  def repository, do: @repository

  @doc """
  A `Signature` message by the key `name` over `payload`, with the prefix of
  `kind`. `kind` is a resource, a key list or `:freshness`. `algorithm` gives
  the hash function. Without it the key signs with the algorithm of its curve.
  """
  def signature(name, kind, payload, algorithm \\ nil) do
    signature = Keys.sign(name, Map.fetch!(@prefixes, kind) <> payload, algorithm)
    %Signed.Signature{key_id: Keys.key_id(name), signature: signature}
  end

  @doc """
  A `Key` message. The default algorithm is the one of the key's curve.
  `algorithm` and `status` can be nil for an absent field, or an integer for
  a value that the enum doesn't define.
  """
  def key(name, opts \\ []) do
    status = Keyword.get(opts, :status, :active)

    %Signed.Key{
      algorithm: Keyword.get(opts, :algorithm, Keys.algorithm(name)),
      public_key: Keys.public_der(name),
      status: Map.get(@statuses, status, status),
      retires_at: Keyword.get(opts, :retires_at)
    }
  end

  def signing_keys(version, expires_at, keys, freshness_keys) do
    Signed.SigningKeys.encode(%Signed.SigningKeys{
      version: version,
      expires_at: expires_at,
      signing_keys: keys,
      freshness_keys: freshness_keys
    })
  end

  def intermediate_keys(version, expires_at, keys, root_keys, min_signing_keys_version \\ nil) do
    Signed.IntermediateKeys.encode(%Signed.IntermediateKeys{
      version: version,
      expires_at: expires_at,
      intermediate_keys: keys,
      root_keys: root_keys,
      min_signing_keys_version: min_signing_keys_version
    })
  end

  def signed_keys(payload, signatures) do
    Signed.SignedKeys.encode(%Signed.SignedKeys{payload: payload, signatures: signatures})
  end

  def signed(payload, signatures, rsa_signature \\ nil) do
    Signed.Signed.encode(%Signed.Signed{
      payload: payload,
      signature: rsa_signature,
      signatures: signatures
    })
  end

  @doc "The bytes that a freshness key signs, without the prefix."
  def freshness_message(expires, payload_hash), do: <<expires::64>> <> payload_hash

  @doc """
  An entry of an `x-hex-freshness` header with the given parameter values.
  `key_id` and `signature` are binaries, which the entry has in hex and in
  base64.
  """
  def freshness_entry(expires, key_id, signature) do
    "expires=#{expires}; key=#{Base.encode16(key_id, case: :lower)}; sig=#{Base.encode64(signature)}"
  end

  @doc """
  The encoded payload of a registry file. `fields` replaces fields of the
  message.
  """
  def payload(resource, fields \\ []) do
    message = struct!(message(resource), fields)
    message.__struct__.encode(message)
  end

  defp message(:names) do
    %Names.Names{
      repository: @repository,
      packages: [%Names.Package{name: "ecto"}, %Names.Package{name: "phoenix"}]
    }
  end

  defp message(:versions) do
    %Versions.Versions{
      repository: @repository,
      packages: [
        %Versions.Package{name: "ecto", versions: ["3.0.0", "3.1.0"], retired: [0]},
        %Versions.Package{name: "phoenix", versions: ["1.7.0"]}
      ]
    }
  end

  defp message(:package) do
    checksum = :crypto.hash(:sha256, "ecto-3.0.0")

    %Package.Package{
      repository: @repository,
      name: "ecto",
      releases: [
        %Package.Release{version: "3.0.0", inner_checksum: checksum, outer_checksum: checksum}
      ]
    }
  end

  defp message(:policy) do
    %Package.Policy{repository: @repository, name: "prod", visibility: :VISIBILITY_PUBLIC}
  end
end
