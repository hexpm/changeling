defmodule Changeling.Cases.PolicyOverrideInvalid do
  @moduledoc """
  Every override of the policy is malformed or has an unknown action or
  retirement reason. The client ignores them, and the restriction applies.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-invalid",
        package: "bellows",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", :allowed},
          {"1.2.0", {:blocked, [:advisory]}},
          {"1.3.0", {:blocked, [:advisory]}}
        ]
      )
    ]
  end
end
