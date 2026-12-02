defmodule Changeling.Registries.IntermediateListMissing do
  @moduledoc """
  The repository has no keys/intermediate file.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: nil)]
  end
end
