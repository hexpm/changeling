defmodule Changeling.Cases.FreshnessNoKeys do
  @moduledoc """
  The client skips the freshness check for a repository without freshness
  keys.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessNoKeys

  @impl true
  def steps do
    [step()]
  end
end
