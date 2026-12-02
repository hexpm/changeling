defmodule Changeling.Cases.IntermediateListUnknownSignerFirst do
  @moduledoc """
  The client ignores the first signature entry and counts the other two.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListUnknownSignerFirst

  @impl true
  def steps do
    [step()]
  end
end
