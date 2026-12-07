defmodule Changeling.Registries.ValidP384Keys do
  @moduledoc """
  Every key of the repository is on P-384 with the algorithm
  KEY_ALGORITHM_ECDSA_P384_SHA384, like the keys of hex.pm: the root keys, the
  intermediate key, the signing key and the freshness key.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing =
      signing_key_list(
        keys: [key("signing-p384")],
        freshness_keys: [key("freshness-p384")],
        signers: ["intermediate-p384"]
      )

    [
      repository(
        intermediate: intermediate_key_list(keys: [key("intermediate-p384")]),
        signing: signing,
        files: registry_files(["signing-p384"]),
        freshness: &header/2
      )
    ]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-p384", now + days(1), payload_hash)
  end
end
