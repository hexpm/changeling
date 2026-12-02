defmodule Changeling.Cases.SigningListServerError do
  @moduledoc """
  The client can't fetch the signing key list and has no stored lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListServerError

  @impl true
  def steps do
    [step(result: :key_list_unavailable)]
  end
end
