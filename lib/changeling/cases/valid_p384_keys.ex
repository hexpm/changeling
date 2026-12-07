defmodule Changeling.Cases.ValidP384Keys do
  @moduledoc """
  The client verifies both key lists, the file and the freshness header with
  P-384 keys and SHA-384.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.ValidP384Keys,
    requires: [:freshness]

  @impl true
  def steps do
    [step()]
  end
end
