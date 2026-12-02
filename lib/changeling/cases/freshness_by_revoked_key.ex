defmodule Changeling.Cases.FreshnessByRevokedKey do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessByRevokedKey,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
