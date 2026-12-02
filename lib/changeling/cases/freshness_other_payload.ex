defmodule Changeling.Cases.FreshnessOtherPayload do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessOtherPayload,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
