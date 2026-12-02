defmodule Changeling.Cases.PayloadOtherRepositoryPackage do
  @moduledoc """
  The signature of the package file is valid, and its payload names another
  repository than the one that the client requested.
  """

  use Changeling.Case, type: :payload, registry: Changeling.Registries.PayloadOtherRepository

  @impl true
  def steps do
    [step(fetch: "packages/ecto", result: :bad_repo_name)]
  end
end
