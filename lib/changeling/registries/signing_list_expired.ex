defmodule Changeling.Registries.SigningListExpired do
  @moduledoc """
  The signing key list expired one second before the server started.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(expires_at: now() - 1))]
  end
end
