defmodule Changeling.Registries.IntermediateListNotGzip do
  @moduledoc """
  The file keys/intermediate isn't gzip data.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: "not gzip")]
  end
end
