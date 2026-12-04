defmodule Changeling.Registries.SigningListOlderAfterIntermediateRevoked do
  @moduledoc """
  The registry has two states. In the first, intermediate-1 signed version 2
  of the signing key list, and intermediate-2 is active too. The second has
  version 2 of the intermediate key list, which revokes intermediate-1 and
  sets min_signing_keys_version to 2. Its signing key list has version 1 and
  is signed by intermediate-2.
  """

  use Changeling.Registry

  @impl true
  def states do
    first =
      repository(
        intermediate: intermediate_key_list(keys: [key("intermediate-1"), key("intermediate-2")]),
        signing: signing_key_list(version: 2)
      )

    second =
      repository(
        intermediate:
          intermediate_key_list(
            version: 2,
            keys: [key("intermediate-1", status: :revoked), key("intermediate-2")],
            min_signing_keys_version: 2
          ),
        signing: signing_key_list(version: 1, signers: ["intermediate-2"])
      )

    [first, second]
  end
end
