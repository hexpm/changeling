defmodule Changeling.Registries.FreshnessPrefixOfResource do
  @moduledoc """
  The freshness key signed the entry with the prefix of the names resource.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = signature("freshness-1", :names, freshness_message(expires, payload_hash))
    freshness_parameters(expires, key_id("freshness-1"), signature.signature)
  end
end
