defmodule Changeling.Cases.PolicyCooldownMonths do
  @moduledoc """
  The cooldown is "1mo". The release 1.1.0 is 10 days old.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "cooldown-month",
        package: "drift",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", {:blocked, [:cooldown]}},
          {"1.2.0", {:blocked, [:cooldown]}}
        ]
      )
    ]
  end
end
