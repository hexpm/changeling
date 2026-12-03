defmodule Changeling.Cases.FreshnessSeventeenEntries do
  @moduledoc """
  A freshness header with more than 16 entries has no valid entries, so the
  client doesn't accept the valid one.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessSeventeenEntries,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
