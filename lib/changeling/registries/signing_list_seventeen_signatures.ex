defmodule Changeling.Registries.SigningListSeventeenSignatures do
  @moduledoc """
  The signing key list has 17 signature entries. The first 16 are by a key
  that the intermediate key list doesn't name. The last is by intermediate-1.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = List.duplicate("intermediate-unlisted", 16) ++ ["intermediate-1"]
    [repository(signing: signing_key_list(signers: signers))]
  end
end
