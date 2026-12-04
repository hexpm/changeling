defmodule Changeling.Registries.IntermediateListRootCompressedPoint do
  @moduledoc """
  The intermediate key list names root-1 with its point in compressed form,
  and root-2. root-1 and root-2 signed it.
  """

  use Changeling.Registry

  @impl true
  def states do
    compressed = %{key("root-1") | public_key: compressed_public_key("root-1")}
    intermediate = intermediate_key_list(root_keys: [compressed, key("root-2")])
    [repository(intermediate: intermediate)]
  end
end
