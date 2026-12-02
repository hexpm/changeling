defmodule Changeling.Cases.FileNotProtobuf do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileNotProtobuf

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
