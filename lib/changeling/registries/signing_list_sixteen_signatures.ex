defmodule Changeling.Registries.SigningListSixteenSignatures do
  @moduledoc """
  The signing key list has 16 signature entries. The first 15 are by a key
  that the intermediate key list doesn't name. The last is by intermediate-1.
  """

  use Changeling.Registry

  @impl true
  def states do
    signers = List.duplicate("intermediate-unlisted", 15) ++ ["intermediate-1"]
    [repository(signing: signing_key_list(signers: signers))]
  end
end
