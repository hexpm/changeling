defmodule Changeling.Cases.FreshnessKeyUppercase do
  @moduledoc """
  The client ignores an entry whose key parameter isn't lowercase hex.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessKeyUppercase,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
