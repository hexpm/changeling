defmodule Changeling.Cases.IntermediateListExpiryTooFar do
  @moduledoc """
  The limit is 400 days after the client's current time.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListExpiryTooFar

  @impl true
  def steps do
    [step(result: :key_list_expiry_too_far)]
  end
end
