defmodule Changeling.Registries.FreshnessExpiredAndUntrusted do
  @moduledoc """
  The freshness header has two entries. The one by the freshness key expired
  one hour before the response. The other is by a key that the signing key
  list doesn't name, and expires in 24 hours.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_header([
      freshness_entry("freshness-1", now - 3600, payload_hash),
      freshness_entry("freshness-unlisted", now + days(1), payload_hash)
    ])
  end
end
