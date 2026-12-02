defmodule Changeling.Cases.IntermediateKeyReplaced do
  @moduledoc """
  A revoked intermediate key signed the stored signing key list, so that list
  doesn't count for the rollback check. The client accepts the new lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateKeyReplaced

  @impl true
  def steps do
    [step(), step()]
  end
end
