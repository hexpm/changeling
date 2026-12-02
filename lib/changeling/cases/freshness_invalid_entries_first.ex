defmodule Changeling.Cases.FreshnessInvalidEntriesFirst do
  @moduledoc """
  The client ignores the two entries that aren't valid and accepts the third.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessInvalidEntriesFirst,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
