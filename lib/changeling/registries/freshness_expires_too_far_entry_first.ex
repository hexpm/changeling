defmodule Changeling.Registries.FreshnessExpiresTooFarEntryFirst do
  @moduledoc """
  The freshness header has two entries by freshness-1. The first expires 61
  days after the response, and the second 24 hours after it.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_header([
      freshness_entry("freshness-1", now + days(61), payload_hash),
      freshness_entry("freshness-1", now + days(1), payload_hash)
    ])
  end
end
