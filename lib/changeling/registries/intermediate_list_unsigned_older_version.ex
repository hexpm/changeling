defmodule Changeling.Registries.IntermediateListUnsignedOlderVersion do
  @moduledoc """
  The registry has two states. The first has version 2 of the intermediate key
  list. The second has version 1, signed by a key that isn't a root key.
  """

  use Changeling.Registry

  @impl true
  def states do
    [
      repository(intermediate: intermediate_key_list(version: 2)),
      repository(intermediate: intermediate_key_list(version: 1, signers: ["root-unknown"]))
    ]
  end
end
