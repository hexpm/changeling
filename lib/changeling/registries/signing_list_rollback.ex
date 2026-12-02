defmodule Changeling.Registries.SigningListRollback do
  @moduledoc """
  The registry has two states. The first has version 2 of the signing key
  list, which revokes signing-1, and files by signing-2. The second serves
  version 1, in which signing-1 is active, and files by signing-1.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]

    current =
      repository(
        signing: signing_key_list(version: 2, keys: signing_keys),
        files: registry_files(["signing-2"])
      )

    [
      current,
      repository()
    ]
  end
end
