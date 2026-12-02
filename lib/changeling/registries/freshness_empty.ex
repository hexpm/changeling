defmodule Changeling.Registries.FreshnessEmpty do
  @moduledoc """
  The freshness header has an empty value.
  """

  use Changeling.Registry

  @impl true
  def states do
    header = fn _payload_hash, _now -> "" end
    [repository(freshness: header)]
  end
end
