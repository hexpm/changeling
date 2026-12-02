defmodule Changeling.Cases.IntermediateListRevokesItsSigner do
  @moduledoc """
  A root key that a list revokes doesn't count as its signer, so one root key
  signed the list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListRevokesItsSigner

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
