defmodule Changeling.Cases.IntermediateListByTwoOfThreeRoots do
  @moduledoc """
  The client is configured with three root keys and the root threshold 2, and
  two of the keys signed the list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByTwoOfThreeRoots

  @impl true
  def steps do
    [step()]
  end
end
