defmodule Changeling.Cases.FileByUnlistedKey do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByUnlistedKey

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
