defmodule Changeling.Cases.IntermediateListRootNotConfigured do
  @moduledoc """
  root-1 and root-2 signed the list, and the client is configured with root-2
  and root-3.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.Valid,
    root_keys: ["root-2", "root-3"]

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
