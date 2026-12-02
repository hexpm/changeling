defmodule Changeling.Registries.IntermediateListByTwoOfThreeRoots do
  @moduledoc """
  The intermediate key list names three root keys, and root-1 and root-3
  signed it.
  """

  use Changeling.Registry, root_keys: ["root-1", "root-2", "root-3"]

  @impl true
  def states do
    root_keys = [key("root-1"), key("root-2"), key("root-3")]
    intermediate = intermediate_key_list(root_keys: root_keys, signers: ["root-1", "root-3"])
    [repository(intermediate: intermediate)]
  end
end
