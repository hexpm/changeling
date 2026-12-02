defmodule Changeling.Registries.FileSignatureNotDer do
  @moduledoc """
  The signature of the names file isn't DER.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [%Signature{key_id: key_id("signing-1"), signature: "not a signature"}]
    [with_names(names_file(signatures))]
  end
end
