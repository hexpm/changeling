defmodule Changeling.Registries.SigningListByRetiringIntermediate do
  @moduledoc """
  The intermediate key list marks the key that signed the signing key list
  KEY_RETIRING.
  """

  use Changeling.Registry

  @impl true
  def states do
    keys = [key("intermediate-1", status: :retiring)]

    [repository(intermediate: intermediate_key_list(keys: keys))]
  end
end
