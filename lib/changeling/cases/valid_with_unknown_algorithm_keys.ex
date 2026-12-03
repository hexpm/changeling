defmodule Changeling.Cases.ValidWithUnknownAlgorithmKeys do
  @moduledoc """
  The client skips the keys of an algorithm that it doesn't implement and
  their entries, and verifies with the other keys.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.ValidWithUnknownAlgorithmKeys,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
