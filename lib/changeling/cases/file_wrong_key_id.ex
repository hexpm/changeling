defmodule Changeling.Cases.FileWrongKeyId do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileWrongKeyId

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
