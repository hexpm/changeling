defmodule Changeling.Cases.FileSignatureWithoutPrefix do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileSignatureWithoutPrefix

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
