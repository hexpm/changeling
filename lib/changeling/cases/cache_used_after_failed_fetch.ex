defmodule Changeling.Cases.CacheUsedAfterFailedFetch do
  @moduledoc """
  A response with a status other than 200 or 304 is a fetch that failed. The
  client uses its cached entry, because the freshness expiry of the entry is
  later than the current time.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.CacheUsedAfterFailedFetch,
    requires: [:cache]

  @impl true
  def steps do
    [step(fetch: "packages/ecto"), step(fetch: "packages/ecto")]
  end
end
