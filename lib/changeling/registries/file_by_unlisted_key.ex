defmodule Changeling.Registries.FileByUnlistedKey do
  @moduledoc """
  A key that the signing key list doesn't name signed the names file.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("signing-unlisted", :names, payload(:names))]
    [with_names(names_file(signatures))]
  end
end
