defmodule Changeling.Registries.SigningListBelowMinSigningKeysVersion do
  @moduledoc """
  The intermediate key list sets min_signing_keys_version to 2. The signing
  key list has version 1.
  """

  use Changeling.Registry

  @impl true
  def states do
    intermediate = intermediate_key_list(min_signing_keys_version: 2)
    [repository(intermediate: intermediate)]
  end
end
