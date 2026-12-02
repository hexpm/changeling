defmodule Changeling.Registries.FreshnessByRevokedKey do
  @moduledoc """
  A freshness key that the signing key list marks KEY_REVOKED signed the entry
  of the freshness header.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-2", now + days(1), payload_hash)
  end
end
