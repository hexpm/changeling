defmodule Changeling.Registries.FileByRevokedKey do
  @moduledoc """
  The signing key list marks the key that signed the registry files
  KEY_REVOKED.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing = signing_key_list(keys: [key("signing-1", status: :revoked), key("signing-2")])
    [repository(signing: signing)]
  end
end
