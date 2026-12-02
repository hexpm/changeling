defmodule Changeling.Registries.FreshnessExpired do
  @moduledoc """
  The entry of the freshness header expired one hour before the response.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-1", now - 3600, payload_hash)
  end
end
