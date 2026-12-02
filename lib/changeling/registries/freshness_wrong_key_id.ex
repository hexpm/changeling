defmodule Changeling.Registries.FreshnessWrongKeyId do
  @moduledoc """
  The signature of the entry verifies with freshness-1. The key parameter
  names freshness-2, which the signing key list marks KEY_REVOKED.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = freshness_signature("freshness-1", expires, payload_hash)
    freshness_parameters(expires, key_id("freshness-2"), signature)
  end
end
