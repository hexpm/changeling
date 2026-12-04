defmodule Changeling.Registries.CacheExpired do
  @moduledoc """
  The registry has two states with the same files. The freshness header of a
  response expires 2 seconds after it. In the second state, the repository
  answers a request for packages/ecto with the status 500.
  """

  use Changeling.Registry

  @impl true
  def states do
    repository = repository(freshness: &header/2)
    [repository, repository]
  end

  defp header(payload_hash, now) do
    freshness_entry("freshness-1", now + 2, payload_hash)
  end

  get "/packages/ecto" do
    if state(conn) == 2 do
      send_resp(conn, 500, "")
    else
      Changeling.Registry.serve(__MODULE__, conn)
    end
  end
end
