defmodule Changeling.Registries.SigningListExpiryTooFar do
  @moduledoc """
  The signing key list expires 120 days after the server started.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(expires_at: now() + days(120)))]
  end
end
