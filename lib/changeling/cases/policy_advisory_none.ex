defmodule Changeling.Cases.PolicyAdvisoryNone do
  @moduledoc """
  The threshold SEVERITY_NONE blocks a release that has any advisory.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "advisory-none",
        package: "bellows",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", {:blocked, [:advisory]}},
          {"1.5.0", {:blocked, [:advisory]}}
        ]
      )
    ]
  end
end
