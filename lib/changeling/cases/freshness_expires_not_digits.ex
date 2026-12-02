defmodule Changeling.Cases.FreshnessExpiresNotDigits do
  @moduledoc """
  The client ignores an entry whose expires parameter isn't decimal digits
  only.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessExpiresNotDigits,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
