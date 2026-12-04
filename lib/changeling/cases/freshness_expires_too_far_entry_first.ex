defmodule Changeling.Cases.FreshnessExpiresTooFarEntryFirst do
  @moduledoc """
  The client ignores the entry that expires more than 60 days ahead and
  accepts the second.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiresTooFarEntryFirst,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
