defmodule Changeling.Registries.FreshnessParametersReordered do
  @moduledoc """
  The entry of the freshness header has its parameters in the order sig, key,
  expires.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = Base.encode64(freshness_signature("freshness-1", expires, payload_hash))

    "sig=#{signature}; key=#{Base.encode16(key_id("freshness-1"), case: :lower)}; expires=#{expires}"
  end
end
