defmodule Changeling.Cases.FreshnessWhitespace do
  @moduledoc """
  The client ignores the whitespace and the first entry, and accepts the
  second entry.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessWhitespace,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
