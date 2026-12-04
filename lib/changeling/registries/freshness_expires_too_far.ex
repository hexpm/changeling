defmodule Changeling.Registries.FreshnessExpiresTooFar do
  @moduledoc """
  The freshness header has one entry by freshness-1, which expires 61 days
  after the response.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-1", now + days(61), payload_hash)
  end
end
