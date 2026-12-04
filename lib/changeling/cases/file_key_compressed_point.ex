defmodule Changeling.Cases.FileKeyCompressedPoint do
  @moduledoc """
  A P-256 key is a key of its algorithm only with a named curve and the
  uncompressed point. The client doesn't verify with the key in the list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileKeyCompressedPoint

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
