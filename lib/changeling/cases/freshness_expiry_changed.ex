defmodule Changeling.Cases.FreshnessExpiryChanged do
  @moduledoc """
  The signature doesn't verify for the expires value of the entry.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiryChanged,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
