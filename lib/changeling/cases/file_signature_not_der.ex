defmodule Changeling.Cases.FileSignatureNotDer do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileSignatureNotDer

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
