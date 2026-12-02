defmodule Changeling.Registries.IntermediateListRevokesItsSigner do
  @moduledoc """
  The intermediate key list marks root-2 KEY_REVOKED, and root-1 and root-2
  signed it.
  """

  use Changeling.Registry

  @impl true
  def states do
    root_keys = [key("root-1"), key("root-2", status: :revoked)]

    [repository(intermediate: intermediate_key_list(root_keys: root_keys))]
  end
end
