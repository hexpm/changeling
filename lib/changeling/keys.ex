defmodule Changeling.Keys do
  @moduledoc """
  The ECDSA keys of the server, by name. A key is generated when a registry
  first names it, so every start of the server has its own keys.

  A key whose name starts with `root-` or contains `p384` is on P-384, like
  the root keys of hex.pm. Every other key is on P-256.
  """

  @doc "The curve of a key: `:secp256r1` or `:secp384r1`."
  def curve(name) do
    if String.starts_with?(name, "root-") or String.contains?(name, "p384") do
      :secp384r1
    else
      :secp256r1
    end
  end

  @doc "The value of `KeyAlgorithm` for the curve of a key."
  def algorithm(name) do
    case curve(name) do
      :secp256r1 -> :KEY_ALGORITHM_ECDSA_P256_SHA256
      :secp384r1 -> :KEY_ALGORITHM_ECDSA_P384_SHA384
    end
  end

  @doc "The hash function of an algorithm."
  def digest(:KEY_ALGORITHM_ECDSA_P256_SHA256), do: :sha256
  def digest(:KEY_ALGORITHM_ECDSA_P384_SHA384), do: :sha384

  def private_key(name) do
    case :persistent_term.get({__MODULE__, name}, nil) do
      nil ->
        key = :public_key.generate_key({:namedCurve, curve(name)})
        :persistent_term.put({__MODULE__, name}, key)
        key

      key ->
        key
    end
  end

  def public_key(name) do
    {:ECPrivateKey, _version, _private, parameters, point, _attributes} = private_key(name)
    {{:ECPoint, point}, parameters}
  end

  @doc "The DER-encoded SubjectPublicKeyInfo of a key."
  def public_der(name) do
    {:SubjectPublicKeyInfo, der, :not_encrypted} = public_entry(name)
    der
  end

  # pem_encode/1 ends its output with an empty line.
  def public_pem(name) do
    String.trim_trailing(:public_key.pem_encode([public_entry(name)])) <> "\n"
  end

  def key_id(name), do: :crypto.hash(:sha256, public_der(name))

  @doc """
  A DER-encoded Ecdsa-Sig-Value over the hash of `message`. The hash function
  is the one of `algorithm`, which is the algorithm of the key's curve if not
  given.
  """
  def sign(name, message, algorithm \\ nil) do
    :public_key.sign(message, digest(algorithm || algorithm(name)), private_key(name))
  end

  defp public_entry(name) do
    :public_key.pem_entry_encode(:SubjectPublicKeyInfo, public_key(name))
  end
end
