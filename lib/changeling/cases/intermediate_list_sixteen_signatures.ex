defmodule Changeling.Cases.IntermediateListSixteenSignatures do
  @moduledoc """
  A key list can have 16 signature entries. The client counts the two entries
  by root keys.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListSixteenSignatures

  @impl true
  def steps do
    [step()]
  end
end
