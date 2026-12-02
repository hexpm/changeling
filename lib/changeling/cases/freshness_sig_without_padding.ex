defmodule Changeling.Cases.FreshnessSigWithoutPadding do
  @moduledoc """
  The client ignores an entry whose sig parameter lacks the base64 padding.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessSigWithoutPadding,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
