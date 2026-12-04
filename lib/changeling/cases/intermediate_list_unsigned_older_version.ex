defmodule Changeling.Cases.IntermediateListUnsignedOlderVersion do
  @moduledoc """
  The client checks the signatures of the intermediate key list before its
  version, so the error is untrusted_key_list and not key_list_rollback. The
  client warns and continues with its stored lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListUnsignedOlderVersion

  @impl true
  def steps do
    [step(), step(warnings: [:untrusted_key_list])]
  end
end
