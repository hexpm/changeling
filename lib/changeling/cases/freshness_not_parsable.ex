defmodule Changeling.Cases.FreshnessNotParsable do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessNotParsable,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
