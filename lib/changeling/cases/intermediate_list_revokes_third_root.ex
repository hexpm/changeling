defmodule Changeling.Cases.IntermediateListRevokesThirdRoot do
  @moduledoc """
  The client is configured with three root keys. The two that the list doesn't
  revoke signed it.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListRevokesThirdRoot

  @impl true
  def steps do
    [step()]
  end
end
