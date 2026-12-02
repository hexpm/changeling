defmodule Changeling.Registries.IntermediateListExpired do
  @moduledoc """
  The intermediate key list expired one second before the server started.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(expires_at: now() - 1))]
  end
end
