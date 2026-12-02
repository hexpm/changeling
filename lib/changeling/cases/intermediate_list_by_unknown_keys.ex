defmodule Changeling.Cases.IntermediateListByUnknownKeys do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByUnknownKeys

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
