defmodule Changeling.Registries.FreshnessMissing do
  @moduledoc """
  The signing key list has freshness keys, and the responses have no freshness
  header.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: fn _payload_hash, _now -> nil end)]
  end
end
