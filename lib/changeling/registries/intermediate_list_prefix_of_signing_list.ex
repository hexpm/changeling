defmodule Changeling.Registries.IntermediateListPrefixOfSigningList do
  @moduledoc """
  The root keys signed the intermediate key list with the prefix of the
  signing key list.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(prefix: :signing_keys))]
  end
end
