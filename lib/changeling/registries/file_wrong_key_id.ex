defmodule Changeling.Registries.FileWrongKeyId do
  @moduledoc """
  The signing key list has two active keys. The signature of the names file
  verifies with signing-1, and its key_id names signing-2.
  """

  use Changeling.Registry

  @impl true
  def states do
    signature = signature("signing-1", :names, payload(:names))
    signatures = [%{signature | key_id: key_id("signing-2")}]
    signing = signing_key_list(keys: [key("signing-1"), key("signing-2")])
    [with_names(names_file(signatures), signing: signing)]
  end
end
