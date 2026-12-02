defmodule Changeling.Cases.PolicyOverrideInvalidRetirement do
  @moduledoc """
  Every RETIREMENT override of the policy is malformed or has an unknown
  retirement reason. The client ignores them, and the restriction applies.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-invalid-retirement",
        package: "crucible",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", {:blocked, [:retirement]}}
        ]
      )
    ]
  end
end
