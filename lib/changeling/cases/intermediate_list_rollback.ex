defmodule Changeling.Cases.IntermediateListRollback do
  @moduledoc """
  The client rejects the older intermediate key list with a warning, continues
  with its stored lists and rejects the file.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListRollback

  @impl true
  def steps do
    [step(), step(result: :untrusted_signature, warnings: [:key_list_rollback])]
  end
end
