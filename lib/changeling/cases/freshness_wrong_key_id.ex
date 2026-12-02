defmodule Changeling.Cases.FreshnessWrongKeyId do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessWrongKeyId,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
