defmodule Changeling.Registries.SigningListAtMinSigningKeysVersion do
  @moduledoc """
  The intermediate key list sets min_signing_keys_version to 1. The signing
  key list has version 1.
  """

  use Changeling.Registry

  @impl true
  def states do
    intermediate = intermediate_key_list(min_signing_keys_version: 1)
    [repository(intermediate: intermediate)]
  end
end
