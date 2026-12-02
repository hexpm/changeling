defmodule Changeling.Registries.SigningListByRevokedIntermediate do
  @moduledoc """
  The intermediate key list marks the key that signed the signing key list
  KEY_REVOKED.
  """

  use Changeling.Registry

  @impl true
  def states do
    keys = [key("intermediate-1", status: :revoked), key("intermediate-2")]

    [repository(intermediate: intermediate_key_list(keys: keys))]
  end
end
