defmodule Changeling.Cases.IntermediateListByIntermediateKeys do
  @moduledoc """
  Only root keys sign the intermediate key list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByIntermediateKeys

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
