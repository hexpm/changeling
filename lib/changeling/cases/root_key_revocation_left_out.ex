defmodule Changeling.Cases.RootKeyRevocationLeftOut do
  @moduledoc """
  The stored list revokes root-3, and the newer list doesn't. A client that is
  configured with root-3 rejects that list, although enough root keys signed
  it. The client warns and continues with its stored lists.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.RootKeyRevocationLeftOut

  @impl true
  def steps do
    [step(), step(warnings: [:untrusted_key_list])]
  end
end
