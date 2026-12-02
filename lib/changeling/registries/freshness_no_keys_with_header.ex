defmodule Changeling.Registries.FreshnessNoKeysWithHeader do
  @moduledoc """
  The signing key list has no freshness keys, and the responses have a
  freshness header.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(freshness_keys: []))]
  end
end
