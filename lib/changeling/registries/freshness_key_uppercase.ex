defmodule Changeling.Registries.FreshnessKeyUppercase do
  @moduledoc """
  The key parameter of the entry has uppercase hex digits.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = Base.encode64(freshness_signature("freshness-1", expires, payload_hash))
    "expires=#{expires}; key=#{Base.encode16(key_id("freshness-1"))}; sig=#{signature}"
  end
end
