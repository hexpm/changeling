defmodule Changeling.Cases.ValidPackage do
  @moduledoc """
  The client accepts a package file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.Valid

  @impl true
  def steps do
    [step(fetch: "packages/ecto")]
  end
end
