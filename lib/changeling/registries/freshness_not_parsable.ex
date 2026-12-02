defmodule Changeling.Registries.FreshnessNotParsable do
  @moduledoc """
  The freshness header has a value that isn't a list of entries.
  """

  use Changeling.Registry

  @impl true
  def states do
    header = fn _payload_hash, _now -> "not a freshness header" end
    [repository(freshness: header)]
  end
end
