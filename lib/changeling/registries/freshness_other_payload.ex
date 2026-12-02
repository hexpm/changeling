defmodule Changeling.Registries.FreshnessOtherPayload do
  @moduledoc """
  The entry of the freshness header is signed for the hash of another payload.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    other_hash = :crypto.hash(:sha256, ["another payload of ", payload_hash])
    freshness_entry("freshness-1", now + days(1), other_hash)
  end
end
