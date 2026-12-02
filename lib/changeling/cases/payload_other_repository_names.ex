defmodule Changeling.Cases.PayloadOtherRepositoryNames do
  @moduledoc """
  The signature of the names file is valid, and its payload names another
  repository than the one that the client requested.
  """

  use Changeling.Case, type: :payload, registry: Changeling.Registries.PayloadOtherRepository

  @impl true
  def steps do
    [step(result: :bad_repo_name)]
  end
end
