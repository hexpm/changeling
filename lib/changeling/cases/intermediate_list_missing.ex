defmodule Changeling.Cases.IntermediateListMissing do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListMissing

  @impl true
  def steps do
    [step(result: :key_list_unavailable)]
  end
end
