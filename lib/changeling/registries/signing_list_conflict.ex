defmodule Changeling.Registries.SigningListConflict do
  @moduledoc """
  The registry has two states. The second serves a signing key list with the
  version of the first and another signing key, and files by that key.
  """

  use Changeling.Registry

  @impl true
  def states do
    conflict =
      repository(
        signing: signing_key_list(keys: [key("signing-1"), key("signing-2")]),
        files: registry_files(["signing-2"])
      )

    [
      repository(),
      conflict
    ]
  end
end
