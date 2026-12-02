defmodule Changeling.Registries.FileByUnusableKeys do
  @moduledoc """
  Eight keys signed the names file. The signing key list names each one, and
  none is usable: no algorithm, the unspecified algorithm, an unknown
  algorithm, no status, the unspecified status, an unknown status,
  KEY_RETIRING and KEY_REVOKED.
  """

  use Changeling.Registry

  @impl true
  def states do
    {names, keys} = Enum.unzip(unusable_signing_keys())
    signatures = Enum.map(names, &signature(&1, :names, payload(:names)))
    signing = signing_key_list(keys: keys ++ [key("signing-1")])
    [with_names(names_file(signatures), signing: signing)]
  end
end
