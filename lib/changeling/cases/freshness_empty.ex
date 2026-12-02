defmodule Changeling.Cases.FreshnessEmpty do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessEmpty,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
