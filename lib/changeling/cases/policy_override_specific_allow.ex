defmodule Changeling.Cases.PolicyOverrideSpecificAllow do
  @moduledoc """
  A DENY override for the package and an ALLOW override with a requirement
  both match 1.0.0. The override with the requirement wins.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-specific-allow",
        package: "bellows",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", {:blocked, [:override_deny]}},
          {"1.3.0", {:blocked, [:override_deny]}}
        ]
      )
    ]
  end
end
