defmodule Changeling.Cases.IntermediateListRootConfiguredTwice do
  @moduledoc """
  The client is configured with root-1 twice, and root-1 signed the list. The
  key counts as one root key.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListByOneRoot,
    root_keys: ["root-1", "root-1"]

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
