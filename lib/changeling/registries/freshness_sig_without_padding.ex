defmodule Changeling.Registries.FreshnessSigWithoutPadding do
  @moduledoc """
  The sig parameter of the entry is base64 without its padding.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = Base.encode64(unpadded_signature(expires, payload_hash), padding: false)

    "expires=#{expires}; key=#{Base.encode16(key_id("freshness-1"), case: :lower)}; sig=#{signature}"
  end

  # A signature whose length is a multiple of 3 bytes has no padding in base64.
  defp unpadded_signature(expires, payload_hash) do
    signature = freshness_signature("freshness-1", expires, payload_hash)

    if rem(byte_size(signature), 3) == 0 do
      unpadded_signature(expires, payload_hash)
    else
      signature
    end
  end
end
