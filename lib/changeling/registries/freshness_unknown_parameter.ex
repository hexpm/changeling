defmodule Changeling.Registries.FreshnessUnknownParameter do
  @moduledoc """
  The entry of the freshness header has the parameters v and note, which the
  specification doesn't define, next to the three that it defines.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    "v=1; " <> freshness_entry("freshness-1", now + days(1), payload_hash) <> "; note=a=b"
  end
end
