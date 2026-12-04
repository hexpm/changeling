defmodule Changeling.Cases.SigningListAtMinSigningKeysVersion do
  @moduledoc """
  The client accepts a signing key list with the version that
  min_signing_keys_version gives.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListAtMinSigningKeysVersion

  @impl true
  def steps do
    [step()]
  end
end
