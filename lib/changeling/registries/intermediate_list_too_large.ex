defmodule Changeling.Registries.IntermediateListTooLarge do
  @moduledoc """
  The intermediate key list is more than 65,536 bytes uncompressed. A revoked
  key of an unknown algorithm makes it that large.
  """

  use Changeling.Registry

  @impl true
  def states do
    keys = [key("intermediate-1"), padding_key(66_000)]
    [repository(intermediate: intermediate_key_list(keys: keys))]
  end
end
