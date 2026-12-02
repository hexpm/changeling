defmodule Changeling.Registries.FreshnessExpiredEntryFirst do
  @moduledoc """
  The freshness header has two entries by the freshness key. The first expired
  one hour before the response, and the second expires in 24 hours.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_header([
      freshness_entry("freshness-1", now - 3600, payload_hash),
      freshness_entry("freshness-1", now + days(1), payload_hash)
    ])
  end
end
