defmodule Changeling.Registries.IntermediateKeyReplaced do
  @moduledoc """
  The registry has two states. The second revokes the intermediate key and
  names a new one. The new key signs a signing key list with the version of
  the first state and a new signing key.
  """

  use Changeling.Registry

  @impl true
  def states do
    intermediate_keys = [key("intermediate-1", status: :revoked), key("intermediate-2")]
    signing_keys = [key("signing-1", status: :revoked), key("signing-2")]

    replaced =
      repository(
        intermediate: intermediate_key_list(version: 2, keys: intermediate_keys),
        signing: signing_key_list(keys: signing_keys, signers: ["intermediate-2"]),
        files: registry_files(["signing-2"])
      )

    [repository(), replaced]
  end
end
