defmodule Changeling.Registries.FreshnessInvalidEntriesFirst do
  @moduledoc """
  The freshness header has three entries: one by a key that the signing key
  list doesn't name, one with a signature that isn't DER, and one that is
  valid.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)

    freshness_header([
      freshness_entry("freshness-unlisted", expires, payload_hash),
      freshness_parameters(expires, key_id("freshness-1"), "not a signature"),
      freshness_entry("freshness-1", expires, payload_hash)
    ])
  end
end
