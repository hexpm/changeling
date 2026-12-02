defmodule Changeling.Cases.FreshnessExpiredAndUntrusted do
  @moduledoc """
  The only entry that a usable freshness key signed is expired. The error is
  freshness_expired, and not untrusted_freshness.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiredAndUntrusted,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :freshness_expired)]
  end
end
