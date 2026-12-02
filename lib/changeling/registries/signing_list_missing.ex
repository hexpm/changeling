defmodule Changeling.Registries.SigningListMissing do
  @moduledoc """
  The repository has no keys/signing file.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: nil)]
  end
end
