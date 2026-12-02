defmodule Changeling.Cases.SigningListExpiryTooFar do
  @moduledoc """
  The limit is 60 days after the client's current time.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListExpiryTooFar

  @impl true
  def steps do
    [step(result: :key_list_expiry_too_far)]
  end
end
