defmodule Changeling.Registries.FreshnessNoKeys do
  @moduledoc """
  The signing key list has no freshness keys, and the responses have no
  freshness header.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing = signing_key_list(freshness_keys: [])
    [repository(signing: signing, freshness: fn _payload_hash, _now -> nil end)]
  end
end
