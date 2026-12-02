defmodule Changeling.Cases.PolicyOverrideAllowOtherPackage do
  @moduledoc """
  An ALLOW override for bellows doesn't apply to drift.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-allow",
        package: "drift",
        decisions: [
          {"1.0.0", :allowed},
          {"1.3.0", {:blocked, [:advisory]}}
        ]
      )
    ]
  end
end
