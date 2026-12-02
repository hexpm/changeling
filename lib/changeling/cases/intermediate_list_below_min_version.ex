defmodule Changeling.Cases.IntermediateListBelowMinVersion do
  @moduledoc """
  The client accepts 2 as the lowest version, and the list has version 1.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.Valid, min_version: 2

  @impl true
  def steps do
    [step(result: :key_list_rollback)]
  end
end
