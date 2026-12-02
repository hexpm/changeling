defmodule Changeling.Cases.PolicyRetirementReasons do
  @moduledoc """
  The policy blocks a release that is retired for one of two reasons.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "retirement-security",
        package: "crucible",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", {:blocked, [:retirement]}},
          {"1.2.0", :allowed},
          {"1.3.0", {:blocked, [:retirement]}},
          {"1.4.0", :allowed},
          {"1.5.0", :allowed}
        ]
      )
    ]
  end
end
