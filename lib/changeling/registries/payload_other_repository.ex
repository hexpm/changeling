defmodule Changeling.Registries.PayloadOtherRepository do
  @moduledoc """
  The payload of every registry file has the repository name other. The
  signing key signed each file.
  """

  use Changeling.Registry

  @impl true
  def states do
    files =
      registry_files()
      |> Map.put("names", other(:names))
      |> Map.put("versions", other(:versions))
      |> Map.put("packages/ecto", other(:package))
      |> Map.put("policies/prod", other(:policy))

    [repository(files: files)]
  end

  defp other(resource), do: signed_file(resource, payload(resource, repository: "other"))
end
