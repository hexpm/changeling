defmodule Changeling.Registries.FileByP384Key do
  @moduledoc """
  A signing key on P-384 with the algorithm KEY_ALGORITHM_ECDSA_P384_SHA384
  signed the names file.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing = signing_key_list(keys: [key("signing-1"), key("signing-p384")])
    signatures = [signature("signing-p384", :names, payload(:names))]
    [with_names(names_file(signatures), signing: signing)]
  end
end
