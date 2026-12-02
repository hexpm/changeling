defmodule Changeling.Registries.FileZeroRsaSignature do
  @moduledoc """
  The names file has 256 zero bytes in field 2 and a valid signature in field
  3.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("signing-1", :names, payload(:names))]
    [with_names(names_file(signatures, zero_rsa_signature()))]
  end
end
