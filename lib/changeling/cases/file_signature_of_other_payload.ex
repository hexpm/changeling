defmodule Changeling.Cases.FileSignatureOfOtherPayload do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileSignatureOfOtherPayload

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
