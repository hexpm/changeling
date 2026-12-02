defmodule Changeling.Registries.IntermediateListByOneRoot do
  @moduledoc """
  One root key, root-1, signed the intermediate key list.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(signers: ["root-1"]))]
  end
end
