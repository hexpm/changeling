defmodule Changeling.Registries.FileByUsableKeyAmongUnusableKeys do
  @moduledoc """
  The signing key list has eight keys that aren't usable and one that is. The
  usable key signed the registry files.
  """

  use Changeling.Registry

  @impl true
  def states do
    {_names, keys} = Enum.unzip(unusable_signing_keys())
    [repository(signing: signing_key_list(keys: keys ++ [key("signing-1")]))]
  end
end
