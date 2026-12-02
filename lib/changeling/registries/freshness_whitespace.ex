defmodule Changeling.Registries.FreshnessWhitespace do
  @moduledoc """
  The freshness header has spaces and tabs around the commas, the semicolons
  and the first equals sign of each parameter. Its first entry is by a key
  that the signing key list doesn't name, and its second entry is valid.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(freshness: &header/2)]
  end

  defp header(payload_hash, now) do
    expires = now + days(1)
    signature = Base.encode64(freshness_signature("freshness-1", expires, payload_hash))
    key = Base.encode16(key_id("freshness-1"), case: :lower)
    other = freshness_entry("freshness-unlisted", expires, payload_hash)
    " #{other} ,\t expires =\t#{expires} ;key = #{key}\t; \tsig= #{signature} "
  end
end
