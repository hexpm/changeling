defmodule Changeling.Cases.FilePrefixOfSigningList do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FilePrefixOfSigningList

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
