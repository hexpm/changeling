defmodule Changeling.Registries.FileKeyOnOtherCurve do
  @moduledoc """
  The signing key list gives a key on P-384 the algorithm
  KEY_ALGORITHM_ECDSA_P256_SHA256. The key signed the names file with SHA-256.
  """

  use Changeling.Registry

  @impl true
  def states do
    algorithm = :KEY_ALGORITHM_ECDSA_P256_SHA256

    signing =
      signing_key_list(keys: [key("signing-1"), key("signing-p384", algorithm: algorithm)])

    signatures = [signature("signing-p384", :names, payload(:names), algorithm)]

    [with_names(names_file(signatures), signing: signing)]
  end
end
