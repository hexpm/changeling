defmodule Changeling.Cases.PolicyCooldownZero do
  @moduledoc """
  The cooldown is "0", which is no minimum age.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "cooldown-zero",
        package: "drift",
        decisions: [
          {"1.0.0", :allowed},
          {"1.2.0", :allowed},
          {"1.3.0", :allowed}
        ]
      )
    ]
  end
end
