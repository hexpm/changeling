defmodule Changeling.Cases.FreshnessMissing do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessMissing,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
