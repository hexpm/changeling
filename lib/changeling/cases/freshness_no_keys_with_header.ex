defmodule Changeling.Cases.FreshnessNoKeysWithHeader do
  @moduledoc """
  The client skips the freshness check for a repository without freshness
  keys, also when a response has the header.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessNoKeysWithHeader

  @impl true
  def steps do
    [step()]
  end
end
