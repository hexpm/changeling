defmodule Changeling.Cases.FreshnessParameterTwice do
  @moduledoc """
  The client ignores an entry that has a parameter twice.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessParameterTwice,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
