defmodule Changeling.Cases.FreshnessExpiresTooFar do
  @moduledoc """
  An entry that expires more than 60 days after the client's current time
  isn't valid, so the header has no valid entry.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiresTooFar,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
