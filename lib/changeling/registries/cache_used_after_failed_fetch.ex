defmodule Changeling.Registries.CacheUsedAfterFailedFetch do
  @moduledoc """
  The registry has two states with the same files. In the second, the
  repository answers a request for packages/ecto with the status 500.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(), repository()]
  end

  get "/packages/ecto" do
    if state(conn) == 2 do
      send_resp(conn, 500, "")
    else
      Changeling.Registry.serve(__MODULE__, conn)
    end
  end
end
