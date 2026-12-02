defmodule Changeling.Registries.FilePrefixOfSigningList do
  @moduledoc """
  The signing key signed the names file with the prefix of the signing key
  list.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("signing-1", :signing_keys, payload(:names))]
    [with_names(names_file(signatures))]
  end
end
