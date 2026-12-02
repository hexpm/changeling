defmodule Changeling.Cases.FileByUnusableKeys do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByUnusableKeys

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
