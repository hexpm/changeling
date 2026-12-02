defmodule Changeling.Cases.PolicyCooldownDays do
  @moduledoc """
  The policy blocks a release that is less than 7 days old. A release without
  a published_at is allowed.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "cooldown-week",
        package: "drift",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", :allowed},
          {"1.2.0", {:blocked, [:cooldown]}},
          {"1.3.0", {:blocked, [:cooldown]}},
          {"1.4.0", :allowed}
        ]
      )
    ]
  end
end
