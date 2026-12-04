defmodule Changeling.Cases.CacheWithoutFreshnessExpiry do
  @moduledoc """
  A cached entry without a freshness expiry has no limit. The client waits
  and then uses the entry after a fetch that failed.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.CacheWithoutFreshnessExpiry,
    requires: [:cache]

  @impl true
  def steps do
    [step(fetch: "packages/ecto"), step(fetch: "packages/ecto", wait: 3)]
  end
end
