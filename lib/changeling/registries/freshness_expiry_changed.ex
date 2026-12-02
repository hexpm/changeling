defmodule Changeling.Registries.FreshnessExpiryChanged do
  @moduledoc """
  The expires parameter of the entry is 24 hours ahead. The signature covers a
  time one hour before the response.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    signature = freshness_signature("freshness-1", now - 3600, payload_hash)
    freshness_parameters(now + days(1), key_id("freshness-1"), signature)
  end
end
