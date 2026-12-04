defmodule Changeling.Cases.RootKeyRevocationReverted do
  @moduledoc """
  The stored list revokes root-3, and the newer list has it active. A client that is
  configured with root-3 rejects that list, although enough root keys signed
  it. The client warns and continues with its stored lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.RootKeyRevocationReverted

  @impl true
  def steps do
    [step(), step(warnings: [:untrusted_key_list])]
  end
end
