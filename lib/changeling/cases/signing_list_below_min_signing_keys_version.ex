defmodule Changeling.Cases.SigningListBelowMinSigningKeysVersion do
  @moduledoc """
  The client rejects a signing key list with a version below
  min_signing_keys_version, also without a stored list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListBelowMinSigningKeysVersion

  @impl true
  def steps do
    [step(result: :key_list_rollback)]
  end
end
