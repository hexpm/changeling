defmodule Changeling.Cases.ValidPolicy do
  @moduledoc """
  The client accepts a policy file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.Valid

  @impl true
  def steps do
    [step(fetch: "policies/prod")]
  end
end
