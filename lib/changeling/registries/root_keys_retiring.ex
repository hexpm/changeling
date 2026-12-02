defmodule Changeling.Registries.RootKeysRetiring do
  @moduledoc """
  The registry has two states. Both mark root-1 and root-2 KEY_RETIRING and
  name the new root keys root-3 and root-4, and all four keys sign. The second
  state has a newer intermediate key list with a new intermediate key and a
  new signing key.
  """

  use Changeling.Registry

  @impl true
  def states do
    intermediate_keys = [key("intermediate-1", status: :revoked), key("intermediate-2")]
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]
    signers = ["root-1", "root-2", "root-3", "root-4"]

    root_keys = [
      key("root-1", status: :retiring, retires_at: now() + days(180)),
      key("root-2", status: :retiring, retires_at: now() + days(180)),
      key("root-3"),
      key("root-4")
    ]

    stored = intermediate_key_list(root_keys: root_keys, signers: signers)

    newer =
      repository(
        intermediate:
          intermediate_key_list(
            version: 2,
            keys: intermediate_keys,
            root_keys: root_keys,
            signers: signers
          ),
        signing: signing_key_list(version: 2, keys: signing_keys, signers: ["intermediate-2"]),
        files: registry_files(["signing-2"])
      )

    [
      repository(intermediate: stored),
      newer
    ]
  end
end
