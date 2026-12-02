defmodule Changeling.Cases.FreshnessPrefixOfResource do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessPrefixOfResource,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
