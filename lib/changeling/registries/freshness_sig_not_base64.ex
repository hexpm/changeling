defmodule Changeling.Registries.FreshnessSigNotBase64 do
  @moduledoc """
  The sig parameter of the entry isn't base64.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(_payload_hash, now) do
    key = Base.encode16(key_id("freshness-1"), case: :lower)
    "expires=#{now + days(1)}; key=#{key}; sig=not-base64!"
  end
end
