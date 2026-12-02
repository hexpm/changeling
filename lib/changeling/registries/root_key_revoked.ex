defmodule Changeling.Registries.RootKeyRevoked do
  @moduledoc """
  The registry has two states. The first marks root-3 KEY_REVOKED. In the
  second, root-1 and root-3 signed a newer intermediate key list, which marks
  root-3 KEY_ACTIVE and has a new intermediate key and a new signing key.
  """

  use Changeling.Registry, root_keys: ["root-1", "root-2", "root-3"]

  @impl true
  def states do
    intermediate_keys = [key("intermediate-1", status: :revoked), key("intermediate-2")]
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]
    revoked = [key("root-1"), key("root-2"), key("root-3", status: :revoked)]
    active = [key("root-1"), key("root-2"), key("root-3")]

    by_revoked_root =
      repository(
        intermediate:
          intermediate_key_list(
            version: 2,
            keys: intermediate_keys,
            root_keys: active,
            signers: ["root-1", "root-3"]
          ),
        signing: signing_key_list(version: 2, keys: signing_keys, signers: ["intermediate-2"]),
        files: registry_files(["signing-2"])
      )

    [
      repository(intermediate: intermediate_key_list(root_keys: revoked)),
      by_revoked_root
    ]
  end
end
