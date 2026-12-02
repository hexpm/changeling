defmodule Changeling.Registries.NamesAndVersionsSwapped do
  @moduledoc """
  The repository serves the names file at the path of the versions file, and
  the versions file at the path of the names file. Each file has the signature
  of its own resource.
  """

  use Changeling.Registry

  @impl true
  def states do
    files =
      registry_files()
      |> Map.put("names", registry_file(:versions))
      |> Map.put("versions", registry_file(:names))

    [repository(files: files)]
  end
end
