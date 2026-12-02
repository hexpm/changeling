defmodule Changeling.Cases.SigningListExpired do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListExpired

  @impl true
  def steps do
    [step(result: :key_list_expired)]
  end
end
