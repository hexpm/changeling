defmodule Changeling.Cases.IntermediateListByOneRoot do
  @moduledoc """
  The root threshold is 2, and one root key signed the list.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByOneRoot

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
