defmodule Changeling.Registries.FileNotProtobuf do
  @moduledoc """
  The names file isn't a Signed message.
  """

  use Changeling.Registry

  @impl true
  def states do
    [with_names(gzip(<<0xFF, 0xFF, 0xFF, 0xFF>>))]
  end
end
