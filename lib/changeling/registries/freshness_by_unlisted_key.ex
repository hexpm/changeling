defmodule Changeling.Registries.FreshnessByUnlistedKey do
  @moduledoc """
  A key that the signing key list doesn't name signed the entry of the
  freshness header.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-unlisted", now + days(1), payload_hash)
  end
end
