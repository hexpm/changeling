defmodule Changeling.Cases.FileByFreshnessKey do
  @moduledoc """
  Only a signing key signs a registry file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByFreshnessKey

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
