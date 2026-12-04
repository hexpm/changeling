defmodule Changeling.Registries.RootKeyRevocationLeftOut do
  @moduledoc """
  The registry has two states. The first marks root-3 KEY_REVOKED. The second
  has version 2 of the intermediate key list, which doesn't name root-3.
  root-1 and root-2 signed both lists.
  """

  use Changeling.Registry, root_keys: ["root-1", "root-2", "root-3"]

  @impl true
  def states do
    revoked = [key("root-1"), key("root-2"), key("root-3", status: :revoked)]

    [
      repository(intermediate: intermediate_key_list(root_keys: revoked)),
      repository(
        intermediate: intermediate_key_list(version: 2, root_keys: [key("root-1"), key("root-2")])
      )
    ]
  end
end
