defmodule Changeling.Registries.Catalog do
  @moduledoc """
  A repository that a client accepts, with more data than the registry
  valid: the packages anvil, bellows, crucible, drift and ember with dependencies,
  advisories, retired releases and releases of different ages, and a policy
  for each policy rule. Each release has a tarball with a small project for
  Mix, rebar3 or Gleam.
  """

  use Changeling.Registry

  alias Changeling.Catalog
  alias Changeling.Proto.{Names, Versions}

  @impl true
  def states do
    packages = Catalog.packages(now())

    files =
      Map.new(packages, &{"packages/#{&1.name}", file(:package, &1)})
      |> Map.merge(Map.new(Catalog.policies(), &{"policies/#{&1.name}", file(:policy, &1)}))
      |> Map.put("names", file(:names, names(packages)))
      |> Map.put("versions", file(:versions, versions(packages)))

    [repository(files: files, tarballs: Catalog.tarballs(now()))]
  end

  defp file(resource, %module{} = message), do: signed_file(resource, module.encode(message))

  defp names(packages) do
    %Names.Names{
      repository: Changeling.Messages.repository(),
      packages: Enum.map(packages, &%Names.Package{name: &1.name})
    }
  end

  defp versions(packages) do
    %Versions.Versions{
      repository: Changeling.Messages.repository(),
      packages:
        for package <- packages do
          releases = Enum.with_index(package.releases)

          %Versions.Package{
            name: package.name,
            versions: Enum.map(package.releases, & &1.version),
            retired: for({release, index} <- releases, release.retired, do: index),
            with_advisories:
              for({release, index} <- releases, release.advisory_indexes != [], do: index)
          }
        end
    }
  end
end
