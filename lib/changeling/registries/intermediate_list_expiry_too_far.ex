defmodule Changeling.Registries.IntermediateListExpiryTooFar do
  @moduledoc """
  The intermediate key list expires 401 days after the server started.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(expires_at: now() + days(401)))]
  end
end
