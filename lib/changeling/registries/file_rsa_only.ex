defmodule Changeling.Registries.FileRsaOnly do
  @moduledoc """
  The names file has 256 zero bytes in field 2 and no signatures in field 3.
  """

  use Changeling.Registry

  @impl true
  def states do
    [with_names(names_file([], zero_rsa_signature()))]
  end
end
