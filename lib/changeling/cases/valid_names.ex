defmodule Changeling.Cases.ValidNames do
  @moduledoc """
  The client accepts the names file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.Valid

  @impl true
  def steps do
    [step()]
  end
end
