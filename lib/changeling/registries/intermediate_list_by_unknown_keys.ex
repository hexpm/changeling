defmodule Changeling.Registries.IntermediateListByUnknownKeys do
  @moduledoc """
  Two keys that aren't root keys of the repository signed the intermediate key
  list.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = ["root-unknown-1", "root-unknown-2"]

    [repository(intermediate: intermediate_key_list(signers: signers))]
  end
end
