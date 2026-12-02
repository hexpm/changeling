defmodule Changeling.Registries.IntermediateListRevokesThirdRoot do
  @moduledoc """
  The intermediate key list names three root keys and marks root-3
  KEY_REVOKED. root-1 and root-2 signed it.
  """

  use Changeling.Registry, root_keys: ["root-1", "root-2", "root-3"]

  @impl true
  def states do
    root_keys = [key("root-1"), key("root-2"), key("root-3", status: :revoked)]
    [repository(intermediate: intermediate_key_list(root_keys: root_keys))]
  end
end
