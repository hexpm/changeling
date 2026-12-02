defmodule Changeling.Cases.IntermediateListPrefixOfSigningList do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListPrefixOfSigningList

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
