defmodule Changeling.Registries.SigningListPrefixOfIntermediateList do
  @moduledoc """
  The intermediate key signed the signing key list with the prefix of the
  intermediate key list.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(prefix: :intermediate_keys))]
  end
end
