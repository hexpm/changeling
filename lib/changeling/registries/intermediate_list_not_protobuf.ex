defmodule Changeling.Registries.IntermediateListNotProtobuf do
  @moduledoc """
  The file keys/intermediate isn't a SignedKeys message.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: gzip(<<0xFF, 0xFF, 0xFF, 0xFF>>))]
  end
end
