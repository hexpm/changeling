defmodule Changeling.Registries.PackageAndPolicySwapped do
  @moduledoc """
  The repository serves the package file at the path of the policy file, and
  the policy file at the path of the package file. Each file has the signature
  of its own resource.
  """

  use Changeling.Registry

  @impl true
  def states do
    files =
      registry_files()
      |> Map.put("packages/ecto", registry_file(:policy))
      |> Map.put("policies/prod", registry_file(:package))

    [repository(files: files)]
  end
end
