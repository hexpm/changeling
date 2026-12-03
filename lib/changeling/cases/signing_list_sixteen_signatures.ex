defmodule Changeling.Cases.SigningListSixteenSignatures do
  @moduledoc """
  A key list can have 16 signature entries. The client accepts the valid one.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListSixteenSignatures

  @impl true
  def steps do
    [step()]
  end
end
