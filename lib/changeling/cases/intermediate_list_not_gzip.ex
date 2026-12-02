defmodule Changeling.Cases.IntermediateListNotGzip do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListNotGzip

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
