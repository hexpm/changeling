defmodule Changeling.Cases.IntermediateListExpired do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListExpired

  @impl true
  def steps do
    [step(result: :key_list_expired)]
  end
end
