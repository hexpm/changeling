defmodule Changeling.Cases.IntermediateListNotProtobuf do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListNotProtobuf

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
