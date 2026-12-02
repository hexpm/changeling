defmodule Changeling.Registries.IntermediateListConflict do
  @moduledoc """
  The registry has two states. The second serves an intermediate key list with
  the version of the first and another intermediate key, a signing key list by
  that key, and files by a new signing key.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]

    conflict =
      repository(
        intermediate: intermediate_key_list(keys: [key("intermediate-1"), key("intermediate-2")]),
        signing: signing_key_list(version: 2, keys: signing_keys, signers: ["intermediate-2"]),
        files: registry_files(["signing-2"])
      )

    [
      repository(),
      conflict
    ]
  end
end
