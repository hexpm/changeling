defmodule Changeling.Registries.ValidWithUnknownAlgorithmKeys do
  @moduledoc """
  Every key list has a key of an algorithm that this version of the
  specification doesn't define: among the root keys, the intermediate keys,
  the signing keys and the freshness keys. Both key lists, the names file and
  the freshness header have an entry by that key before the valid entries.
  """

  use Changeling.Registry

  @public_key "a public key of another algorithm"
  @signature "a signature of another algorithm"

  @impl true
  def states do
    unknown = %Key{algorithm: 1000, public_key: @public_key, status: :KEY_ACTIVE}
    entry = %Signature{key_id: key_id(), signature: @signature}
    names = names_file([entry, signature("signing-1", :names, payload(:names))])

    [
      with_names(names,
        intermediate:
          intermediate_key_list(
            keys: [unknown, key("intermediate-1")],
            root_keys: [unknown, key("root-1"), key("root-2")],
            other_signatures: [entry]
          ),
        signing:
          signing_key_list(
            keys: [unknown, key("signing-1")],
            freshness_keys: [unknown | freshness_keys()],
            other_signatures: [entry]
          ),
        freshness: &header/2
      )
    ]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)

    freshness_header([
      freshness_parameters(expires, key_id(), @signature),
      freshness_entry("freshness-1", expires, payload_hash)
    ])
  end

  defp key_id, do: :crypto.hash(:sha256, @public_key)
end
