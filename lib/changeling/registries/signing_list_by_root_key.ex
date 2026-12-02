defmodule Changeling.Registries.SigningListByRootKey do
  @moduledoc """
  A root key signed the signing key list.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(signers: ["root-1"]))]
  end
end
