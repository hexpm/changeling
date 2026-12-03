defmodule Changeling.Cases.FreshnessSixteenEntries do
  @moduledoc """
  A freshness header can have 16 entries. The client accepts the valid one.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessSixteenEntries,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
