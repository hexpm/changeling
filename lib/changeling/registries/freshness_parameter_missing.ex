defmodule Changeling.Registries.FreshnessParameterMissing do
  @moduledoc """
  The entry of the freshness header has no key parameter.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = Base.encode64(freshness_signature("freshness-1", expires, payload_hash))
    "expires=#{expires}; sig=#{signature}"
  end
end
