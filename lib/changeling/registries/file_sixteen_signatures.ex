defmodule Changeling.Registries.FileSixteenSignatures do
  @moduledoc """
  The names file has 16 signature entries. The first 15 are by a key that
  the signing key list doesn't name. The last is valid.
  """

  use Changeling.Registry

  @impl true
  def states do
    unlisted = signature("signing-unlisted", :names, payload(:names))
    valid = signature("signing-1", :names, payload(:names))

    [with_names(names_file(List.duplicate(unlisted, 15) ++ [valid]))]
  end
end
