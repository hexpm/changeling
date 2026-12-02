defmodule Changeling.Cases.PolicyOverrideSpecificDeny do
  @moduledoc """
  An ALLOW override for the package and a DENY override with a requirement
  both match 1.0.0. The override with the requirement wins.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-specific-deny",
        package: "bellows",
        decisions: [
          {"1.0.0", {:blocked, [:override_deny]}},
          {"1.1.0", :allowed},
          {"1.3.0", :allowed}
        ]
      )
    ]
  end
end
