defmodule Changeling.Cases.FreshnessExpiredEntryFirst do
  @moduledoc """
  One valid entry that isn't expired is enough. The client accepts the
  response.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiredEntryFirst,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
