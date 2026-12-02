defmodule Changeling.CatalogTest do
  use ExUnit.Case, async: true

  alias Changeling.Proto.Package.Package
  alias Changeling.Proto.Signed.Signed
  alias Changeling.Registries

  setup_all do
    [repository] = Registries.states(Registries.Catalog)
    %{repository: repository}
  end

  test "every release has a tarball that hex_core unpacks, with the checksums of the registry",
       %{repository: repository} do
    for {"packages/" <> name, body} <- repository.files,
        package = Package.decode(Signed.decode(:zlib.gunzip(body)).payload),
        release <- package.releases do
      tarball = Map.fetch!(repository.tarballs, "tarballs/#{name}-#{release.version}.tar")

      assert {:ok, unpacked} = :hex_tarball.unpack(tarball, :memory)
      assert unpacked.inner_checksum == release.inner_checksum
      assert unpacked.outer_checksum == release.outer_checksum
      assert %{"name" => ^name, "build_tools" => [tool]} = unpacked.metadata
      assert unpacked.metadata["version"] == release.version
      assert tool in ["mix", "rebar3", "gleam"]

      files = Enum.map(unpacked.contents, fn {path, _contents} -> List.to_string(path) end)
      assert Enum.sort(files) == Enum.sort(unpacked.metadata["files"])

      assert Enum.sort(Map.keys(unpacked.metadata["requirements"])) ==
               Enum.sort(Enum.map(release.dependencies, & &1.package))
    end
  end

  test "every tarball belongs to a release", %{repository: repository} do
    releases =
      for {"packages/" <> name, body} <- repository.files,
          package = Package.decode(Signed.decode(:zlib.gunzip(body)).payload),
          release <- package.releases,
          do: "tarballs/#{name}-#{release.version}.tar"

    assert Enum.sort(releases) == Enum.sort(Map.keys(repository.tarballs))
    assert length(releases) == 22
  end

  test "the mix and rebar3 sources compile", %{repository: repository} do
    {:ok, %{contents: contents}} =
      :hex_tarball.unpack(repository.tarballs["tarballs/anvil-1.0.0.tar"], :memory)

    {_path, source} = List.keyfind(contents, ~c"lib/anvil.ex", 0)
    assert [{Anvil, _binary}] = Code.compile_string(source)
    assert Anvil.version() == "1.0.0"

    {:ok, %{contents: contents}} =
      :hex_tarball.unpack(repository.tarballs["tarballs/bellows-1.0.0.tar"], :memory)

    {_path, source} = List.keyfind(contents, ~c"src/bellows.erl", 0)
    {:ok, tokens, _end} = :erl_scan.string(String.to_charlist(source))
    assert {:ok, _forms} = parse_forms(tokens)
  end

  defp parse_forms(tokens) do
    tokens
    |> Enum.chunk_while([], &chunk_form/2, fn rest -> {:cont, rest} end)
    |> Enum.reject(&(&1 == []))
    |> Enum.reduce_while({:ok, []}, fn form, {:ok, forms} ->
      case :erl_parse.parse_form(form) do
        {:ok, parsed} -> {:cont, {:ok, [parsed | forms]}}
        error -> {:halt, error}
      end
    end)
  end

  defp chunk_form({:dot, _line} = token, form), do: {:cont, Enum.reverse([token | form]), []}
  defp chunk_form(token, form), do: {:cont, [token | form]}
end
