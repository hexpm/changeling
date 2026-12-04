defmodule Changeling.Cases.CacheExpired do
  @moduledoc """
  The client waits until the freshness expiry of its cached entry has passed.
  It then doesn't use the entry after a fetch that failed.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.CacheExpired,
    requires: [:cache, :freshness]

  @impl true
  def steps do
    [step(fetch: "packages/ecto"), step(fetch: "packages/ecto", result: :cache_expired, wait: 3)]
  end
end
