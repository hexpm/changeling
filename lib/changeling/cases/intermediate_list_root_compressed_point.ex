defmodule Changeling.Cases.IntermediateListRootCompressedPoint do
  @moduledoc """
  A root key entry in another encoding doesn't match the configured root key
  that its status is for. The client rejects a list with such an entry of an
  ECDSA algorithm.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListRootCompressedPoint

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
