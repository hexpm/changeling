defmodule Changeling.Registries.FreshnessBySigningKey do
  @moduledoc """
  A signing key signed the entry of the freshness header.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_entry("signing-1", now + days(1), payload_hash)
  end
end
