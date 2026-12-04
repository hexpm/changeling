defmodule Changeling.Registries.SigningListTooLarge do
  @moduledoc """
  The signing key list is 65,537 bytes uncompressed. A revoked key of an
  unknown algorithm makes it that large.
  """

  use Changeling.Registry

  @size 65_537

  @impl true
  def states do
    [repository(signing: list_of_size(@size))]
  end

  defp list_of_size(size, padding \\ @size) do
    list = signing_key_list(keys: [key("signing-1"), padding_key(padding)])

    case byte_size(:zlib.gunzip(list)) do
      ^size -> list
      actual -> list_of_size(size, padding - (actual - size))
    end
  end
end
