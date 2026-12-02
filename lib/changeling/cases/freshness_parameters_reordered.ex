defmodule Changeling.Cases.FreshnessParametersReordered do
  @moduledoc """
  The parameters of an entry can be in any order.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessParametersReordered,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
