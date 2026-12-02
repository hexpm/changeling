defmodule Changeling.Cases.PolicyCooldownWeeks do
  @moduledoc """
  The cooldown is "2w". The release 1.1.0 is 10 days old.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "cooldown-two-weeks",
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
