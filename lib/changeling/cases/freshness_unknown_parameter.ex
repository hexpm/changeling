defmodule Changeling.Cases.FreshnessUnknownParameter do
  @moduledoc """
  The client ignores a parameter with a name that it doesn't know.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessUnknownParameter,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
