defmodule Changeling.Registries.SigningListRevokedSignerFirst do
  @moduledoc """
  The signing key list has two signature entries. The first is by an
  intermediate key that the intermediate key list marks KEY_REVOKED, and the
  second is by the active one.
  """

  use Changeling.Registry

  @impl true
  def states do
    keys = [key("intermediate-2", status: :revoked), key("intermediate-1")]
    intermediate = intermediate_key_list(keys: keys)
    signing = signing_key_list(signers: ["intermediate-2", "intermediate-1"])
    [repository(intermediate: intermediate, signing: signing)]
  end
end
