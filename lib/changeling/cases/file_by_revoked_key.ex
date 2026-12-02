defmodule Changeling.Cases.FileByRevokedKey do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByRevokedKey

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
