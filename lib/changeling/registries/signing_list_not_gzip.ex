defmodule Changeling.Registries.SigningListNotGzip do
  @moduledoc """
  The file keys/signing isn't gzip data.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: "not gzip")]
  end
end
