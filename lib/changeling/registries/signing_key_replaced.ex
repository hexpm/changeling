defmodule Changeling.Registries.SigningKeyReplaced do
  @moduledoc """
  The registry has two states. The second has a newer signing key list, which
  revokes the signing key and names a new one, and files by the new key.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]

    replaced =
      repository(
        signing: signing_key_list(version: 2, keys: signing_keys),
        files: registry_files(["signing-2"])
      )

    [repository(), replaced]
  end
end
