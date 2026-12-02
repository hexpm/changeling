defmodule Changeling.Cases.FreshnessByUnlistedKey do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessByUnlistedKey,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
