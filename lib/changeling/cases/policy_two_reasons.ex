defmodule Changeling.Cases.PolicyTwoReasons do
  @moduledoc """
  The policy has a limit for advisories and a cooldown. The release 1.3.0 is
  blocked for both reasons.
  """

  use Changeling.Case,
    type: :policy,
    registry: Changeling.Registries.Catalog,
    requires: [:advisories]

  @impl true
  def steps do
    [
      evaluate(
        policy: "advisory-and-cooldown",
        package: "drift",
        decisions: [
          {"1.1.0", :allowed},
          {"1.2.0", {:blocked, [:cooldown]}},
          {"1.3.0", {:blocked, [:advisory, :cooldown]}}
        ]
      )
    ]
  end
end
