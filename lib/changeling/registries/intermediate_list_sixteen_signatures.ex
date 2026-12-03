defmodule Changeling.Registries.IntermediateListSixteenSignatures do
  @moduledoc """
  The intermediate key list has 16 signature entries. The first 14 are by a
  key that isn't a root key. The last two are by root-1 and root-2.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = List.duplicate("root-unknown", 14) ++ ["root-1", "root-2"]
    [repository(intermediate: intermediate_key_list(signers: signers))]
  end
end
