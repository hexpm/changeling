defmodule Changeling.Cases.FilePackageAsPolicy do
  @moduledoc """
  The client verifies with the prefix of the resource that it requested, and
  rejects the file.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.PackageAndPolicySwapped

  @impl true
  def steps do
    [step(fetch: "policies/prod", result: :untrusted_signature)]
  end
end
