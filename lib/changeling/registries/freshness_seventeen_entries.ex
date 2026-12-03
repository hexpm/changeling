defmodule Changeling.Registries.FreshnessSeventeenEntries do
  @moduledoc """
  The freshness header has 17 entries. The first 16 are by a key that the
  signing key list doesn't name. The last is valid.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    unlisted = freshness_entry("freshness-unlisted", expires, payload_hash)
    valid = freshness_entry("freshness-1", expires, payload_hash)

    freshness_header(List.duplicate(unlisted, 16) ++ [valid])
  end
end
