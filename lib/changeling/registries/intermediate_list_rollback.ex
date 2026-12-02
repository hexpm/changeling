defmodule Changeling.Registries.IntermediateListRollback do
  @moduledoc """
  The registry has two states. The first has version 2 of the intermediate key
  list, which revokes intermediate-1. The second serves version 1, in which
  intermediate-1 is active, a signing key list by that key, and files by a new
  signing key.
  """

  use Changeling.Registry

  @impl true
  def states do
    intermediate_keys = [key("intermediate-1", status: :revoked), key("intermediate-2")]
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]

    current =
      repository(
        intermediate: intermediate_key_list(version: 2, keys: intermediate_keys),
        signing: signing_key_list(signers: ["intermediate-2"])
      )

    older =
      repository(
        signing: signing_key_list(version: 2, keys: signing_keys),
        files: registry_files(["signing-2"])
      )

    [
      current,
      older
    ]
  end
end
