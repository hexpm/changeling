defmodule Changeling.Cases.SigningListPrefixOfIntermediateList do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListPrefixOfIntermediateList

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
