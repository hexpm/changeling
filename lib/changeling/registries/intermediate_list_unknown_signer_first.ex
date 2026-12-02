defmodule Changeling.Registries.IntermediateListUnknownSignerFirst do
  @moduledoc """
  The intermediate key list has three signature entries. The first is by a key
  that isn't a root key. The others are by root-1 and root-2.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = ["root-unknown", "root-1", "root-2"]
    [repository(intermediate: intermediate_key_list(signers: signers))]
  end
end
