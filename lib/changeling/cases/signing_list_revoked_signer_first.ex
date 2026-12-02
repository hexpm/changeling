defmodule Changeling.Cases.SigningListRevokedSignerFirst do
  @moduledoc """
  The client ignores the first signature entry and accepts the second.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListRevokedSignerFirst

  @impl true
  def steps do
    [step()]
  end
end
