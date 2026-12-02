defmodule Changeling.Cases.FreshnessSigNotBase64 do
  @moduledoc """
  The client ignores an entry whose sig parameter isn't base64.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FreshnessSigNotBase64,
    requires: [:freshness]

  @impl true
  def steps do
    [step(result: :untrusted_freshness)]
  end
end
