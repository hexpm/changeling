defmodule Changeling.Cases.SigningListOlderAfterIntermediateRevoked do
  @moduledoc """
  The stored signing key list doesn't count for the rollback check, because a
  revoked key signed it. min_signing_keys_version still makes the client
  reject the older list. The client warns and continues with its stored
  lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListOlderAfterIntermediateRevoked

  @impl true
  def steps do
    [step(), step(warnings: [:key_list_rollback])]
  end
end
