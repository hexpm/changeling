defmodule Changeling.Registries.FreshnessParameterTwice do
  @moduledoc """
  The entry of the freshness header has the expires parameter twice, with one
  value.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    freshness_entry("freshness-1", expires, payload_hash) <> "; expires=#{expires}"
  end
end
