defmodule Changeling.Registries.FileKeyCompressedPoint do
  @moduledoc """
  The signing key list has signing-1 with its point in compressed form. The
  names file has a signature by signing-1 with the key_id of that encoding.
  """

  use Changeling.Registry

  @impl true
  def states do
    public_key = compressed_public_key("signing-1")
    compressed = %{key("signing-1") | public_key: public_key}
    signature = signature("signing-1", :names, payload(:names))
    names = names_file([%{signature | key_id: :crypto.hash(:sha256, public_key)}])

    [with_names(names, signing: signing_key_list(keys: [compressed]))]
  end
end
