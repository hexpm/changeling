defmodule Changeling.Cases.PayloadOtherNamePackage do
  @moduledoc """
  The signature of the package file is valid, and its payload names another
  package than the one that the client requested.
  """

  use Changeling.Case, type: :payload, registry: Changeling.Registries.PayloadOtherName

  @impl true
  def steps do
    [step(fetch: "packages/ecto", result: :bad_repo_name)]
  end
end
