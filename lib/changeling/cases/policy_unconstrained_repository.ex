defmodule Changeling.Cases.PolicyUnconstrainedRepository do
  @moduledoc """
  The policy has an entry for another repository only. The releases of this
  repository are unconstrained.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "other-repository",
        package: "anvil",
        decisions: [
          {"1.0.0", :allowed},
          {"2.0.0", :allowed}
        ]
      )
    ]
  end
end
