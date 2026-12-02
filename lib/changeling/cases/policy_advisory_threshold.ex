defmodule Changeling.Cases.PolicyAdvisoryThreshold do
  @moduledoc """
  The policy blocks an advisory of high severity or above. A release is
  blocked by the highest severity among its advisories.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "advisory-high",
        package: "bellows",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", :allowed},
          {"1.2.0", {:blocked, [:advisory]}},
          {"1.3.0", {:blocked, [:advisory]}},
          {"1.4.0", {:blocked, [:advisory]}},
          {"1.5.0", :allowed}
        ]
      )
    ]
  end
end
