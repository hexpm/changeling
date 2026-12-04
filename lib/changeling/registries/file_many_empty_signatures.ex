defmodule Changeling.Registries.FileManyEmptySignatures do
  @moduledoc """
  The names file is 16,333 bytes of gzip data. They expand to 16 MiB, which
  are 8,388,608 empty signature entries and no payload.
  """

  use Changeling.Registry

  @body :zlib.gzip(:binary.copy(<<0x1A, 0x00>>, 8_388_608))

  @impl true
  def states do
    [repository()]
  end

  get "/names" do
    send_resp(conn, 200, @body)
  end
end
