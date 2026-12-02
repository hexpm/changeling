defmodule Changeling.Registries.PayloadOtherName do
  @moduledoc """
  The file at packages/ecto has the payload of the package phoenix, and the
  file at policies/prod has the payload of the policy staging. The signing key
  signed both.
  """

  use Changeling.Registry

  @impl true
  def states do
    files =
      registry_files()
      |> Map.put("packages/ecto", signed_file(:package, payload(:package, name: "phoenix")))
      |> Map.put("policies/prod", signed_file(:policy, payload(:policy, name: "staging")))

    [repository(files: files)]
  end
end
