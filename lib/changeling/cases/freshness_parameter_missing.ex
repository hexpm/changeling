defmodule Changeling.Cases.FreshnessParameterMissing do
  @moduledoc """
  The client ignores an entry that lacks one of the three parameters.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessParameterMissing,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
