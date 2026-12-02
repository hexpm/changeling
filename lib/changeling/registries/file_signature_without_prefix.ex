defmodule Changeling.Registries.FileSignatureWithoutPrefix do
  @moduledoc """
  The signature of the names file is over the payload without a prefix.
  """

  use Changeling.Registry

  @impl true
  def states do
    signature = Changeling.Keys.sign("signing-1", payload(:names))
    signatures = [%Signature{key_id: key_id("signing-1"), signature: signature}]
    [with_names(names_file(signatures))]
  end
end
