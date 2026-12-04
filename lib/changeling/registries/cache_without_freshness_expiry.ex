defmodule Changeling.Registries.CacheWithoutFreshnessExpiry do
  @moduledoc """
  The registry has two states with the same files. The signing key list has no
  freshness keys, and no response has a freshness header. In the second
  state, the repository answers a request for packages/ecto with the status
  500.
  """

  use Changeling.Registry

  @impl true
  def states do
    repository =
      repository(
        signing: signing_key_list(freshness_keys: []),
        freshness: fn _payload_hash, _now -> nil end
      )

    [repository, repository]
  end

  get "/packages/ecto" do
    if state(conn) == 2 do
      send_resp(conn, 500, "")
    else
      Changeling.Registry.serve(__MODULE__, conn)
    end
  end
end
