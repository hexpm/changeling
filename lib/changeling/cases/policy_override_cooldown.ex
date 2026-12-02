defmodule Changeling.Cases.PolicyOverrideCooldown do
  @moduledoc """
  A COOLDOWN override bypasses the cooldown only. The advisory restriction
  still blocks 1.3.0.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-cooldown",
        package: "drift",
        decisions: [
          {"1.1.0", :allowed},
          {"1.2.0", :allowed},
          {"1.3.0", {:blocked, [:advisory]}}
        ]
      )
    ]
  end
end
