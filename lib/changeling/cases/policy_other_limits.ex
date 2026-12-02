defmodule Changeling.Cases.PolicyOtherLimits do
  @moduledoc """
  The policy has a limit for advisories only. A release that is 3 days old
  and has no advisory is allowed.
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
        package: "drift",
        decisions: [
          {"1.2.0", :allowed},
          {"1.3.0", {:blocked, [:advisory]}}
        ]
      )
    ]
  end
end
