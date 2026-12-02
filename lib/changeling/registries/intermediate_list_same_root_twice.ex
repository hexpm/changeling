defmodule Changeling.Registries.IntermediateListSameRootTwice do
  @moduledoc """
  The intermediate key list has two signature entries by root-1 and none by
  root-2.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(signers: ["root-1", "root-1"]))]
  end
end
