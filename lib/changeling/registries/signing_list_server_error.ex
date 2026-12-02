defmodule Changeling.Registries.SigningListServerError do
  @moduledoc """
  The repository answers a request for keys/signing with the status 500.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository()]
  end

  get "/keys/signing" do
    send_resp(conn, 500, "")
  end
end
