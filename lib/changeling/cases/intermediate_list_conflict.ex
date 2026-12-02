defmodule Changeling.Cases.IntermediateListConflict do
  @moduledoc """
  The client rejects the second intermediate key list with a warning,
  continues with its stored lists and rejects the file.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListConflict

  @impl true
  def steps do
    [step(), step(result: :untrusted_signature, warnings: [:key_list_conflict])]
  end
end
