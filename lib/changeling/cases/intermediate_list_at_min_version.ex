defmodule Changeling.Cases.IntermediateListAtMinVersion do
  @moduledoc """
  The client accepts 2 as the lowest version, and the list has version 2.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListVersion2,
    min_version: 2

  @impl true
  def steps do
    [step()]
  end
end
