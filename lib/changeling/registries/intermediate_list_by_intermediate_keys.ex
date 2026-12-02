defmodule Changeling.Registries.IntermediateListByIntermediateKeys do
  @moduledoc """
  Two intermediate keys that the list names signed the intermediate key list.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = ["intermediate-1", "intermediate-2"]
    keys = [key("intermediate-1"), key("intermediate-2")]

    [repository(intermediate: intermediate_key_list(keys: keys, signers: signers))]
  end
end
