defmodule Changeling.Tarball do
  @moduledoc """
  Builds a package tarball as the `package_tarball.md` specification
  describes it. The same input gives the same bytes.
  """

  # 2000-01-01T00:00:00Z, the time that the specification recommends for
  # every entry.
  @time 946_684_800

  @type t() :: %{tarball: binary(), inner_checksum: binary(), outer_checksum: binary()}

  @doc """
  A tarball with the given metadata and files. `metadata` is a list of
  `{key, value}` with terms that `metadata.config` can hold, and `files` is
  a list of `{path, contents}`.
  """
  @spec build([{String.t(), term()}], [{String.t(), binary()}]) :: t()
  def build(metadata, files) do
    version = "3"
    metadata = metadata |> Enum.sort() |> Enum.map_join(&:io_lib.format("~tp.~n", [&1]))
    contents = :zlib.gzip(tar(Enum.sort(files)))
    inner_checksum = :crypto.hash(:sha256, [version, metadata, contents])

    tarball =
      tar([
        {"VERSION", version},
        {"CHECKSUM", Base.encode16(inner_checksum)},
        {"metadata.config", metadata},
        {"contents.tar.gz", contents}
      ])

    %{
      tarball: tarball,
      inner_checksum: inner_checksum,
      outer_checksum: :crypto.hash(:sha256, tarball)
    }
  end

  # erl_tar writes to a file. A file in memory takes the place of one on disk.
  defp tar(files) do
    {:ok, file} = :file.open(~c"", [:ram, :read, :write, :binary])

    {:ok, tar} =
      :erl_tar.init(file, :write, fn
        :write, {file, data} -> :file.write(file, data)
        :position, {file, position} -> :file.position(file, position)
        :read2, {file, size} -> :file.read(file, size)
        :close, _file -> :ok
      end)

    for {path, contents} <- files do
      options = [atime: @time, mtime: @time, ctime: @time, uid: 0, gid: 0]
      :ok = :erl_tar.add(tar, contents, String.to_charlist(path), options)
    end

    :ok = :erl_tar.close(tar)
    {:ok, size} = :file.position(file, :eof)
    {:ok, binary} = :file.pread(file, 0, size)
    :ok = :file.close(file)
    binary
  end
end
