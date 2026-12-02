defmodule Changeling.Cases.FreshnessExpired do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpired,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :freshness_expired)]
  end
end
