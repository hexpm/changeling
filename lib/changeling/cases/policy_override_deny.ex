defmodule Changeling.Cases.PolicyOverrideDeny do
  @moduledoc """
  A DENY override with a requirement blocks the releases that satisfy it.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-deny",
        package: "anvil",
        decisions: [
          {"1.0.0", {:blocked, [:override_deny]}},
          {"1.1.0", {:blocked, [:override_deny]}},
          {"2.0.0", :allowed}
        ]
      )
    ]
  end
end
