defmodule Changeling.Cases.PolicyOverrideAdvisory do
  @moduledoc """
  An ADVISORY override names an alias of one advisory in lowercase. It
  removes that advisory only.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-advisory",
        package: "bellows",
        decisions: [
          {"1.2.0", :allowed},
          {"1.3.0", {:blocked, [:advisory]}},
          {"1.4.0", :allowed}
        ]
      )
    ]
  end
end
