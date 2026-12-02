defmodule Changeling.Cases.PayloadOtherNamePolicy do
  @moduledoc """
  The signature of the policy file is valid, and its payload names another
  policy than the one that the client requested.
  """

  use Changeling.Case, type: :payload, registry: Changeling.Registries.PayloadOtherName

  @impl true
  def steps do
    [step(fetch: "policies/prod", result: :bad_repo_name)]
  end
end
