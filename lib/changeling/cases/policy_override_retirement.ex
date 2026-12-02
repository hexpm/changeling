defmodule Changeling.Cases.PolicyOverrideRetirement do
  @moduledoc """
  A RETIREMENT override accepts one retirement reason. A release retired for
  another listed reason stays blocked.
  """

  use Changeling.Case, type: :policy, registry: Changeling.Registries.Catalog

  @impl true
  def steps do
    [
      evaluate(
        policy: "override-retirement",
        package: "crucible",
        decisions: [
          {"1.0.0", :allowed},
          {"1.1.0", :allowed},
          {"1.2.0", {:blocked, [:retirement]}}
        ]
      )
    ]
  end
end
