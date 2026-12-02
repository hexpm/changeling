defmodule Changeling.Cases.FileNotGzip do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileNotGzip

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
