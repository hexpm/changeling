defmodule Changeling.Registries.FreshnessExpiresNotDigits do
  @moduledoc """
  The expires parameter of the entry starts with a plus sign.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    String.replace(
      freshness_entry("freshness-1", now + days(1), payload_hash),
      "expires=",
      "expires=+"
    )
  end
end
