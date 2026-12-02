defmodule Changeling.Cases.IntermediateListSameRootTwice do
  @moduledoc """
  Two signature entries by one key count as one root key.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListSameRootTwice

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
