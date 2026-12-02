defmodule Changeling.Cases.ValidVersions do
  @moduledoc """
  The client accepts the versions file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.Valid

  @impl true
  def steps do
    [step(fetch: "versions")]
  end
end
