defmodule Changeling.Cases.FreshnessBySigningKey do
  @moduledoc """
  Only a freshness key signs the freshness header.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessBySigningKey,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
