defmodule Changeling.Registries.SigningListNotProtobuf do
  @moduledoc """
  The file keys/signing isn't a SignedKeys message.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: gzip(<<0xFF, 0xFF, 0xFF, 0xFF>>))]
  end
end
