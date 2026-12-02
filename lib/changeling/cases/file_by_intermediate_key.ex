defmodule Changeling.Cases.FileByIntermediateKey do
  @moduledoc """
  Only a signing key signs a registry file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByIntermediateKey

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
