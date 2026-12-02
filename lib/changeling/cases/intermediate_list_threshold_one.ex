defmodule Changeling.Cases.IntermediateListThresholdOne do
  @moduledoc """
  The client is configured with root-1 and the root threshold 1, and root-1
  signed the list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByOneRoot,
    root_keys: ["root-1"],
    root_threshold: 1

  @impl true
  def steps do
    [step()]
  end
end
