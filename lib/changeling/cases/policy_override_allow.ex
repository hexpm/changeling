defmodule Changeling.Cases.PolicyOverrideAllow do
  @moduledoc """
  An ALLOW override for the package bypasses the advisory restriction.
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
        package: "bellows",
        decisions: [
          {"1.0.0", :allowed},
          {"1.3.0", :allowed},
          {"1.4.0", :allowed}
        ]
      )
    ]
  end
end
