defmodule Changeling.Cases.SigningListMissing do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListMissing

  @impl true
  def steps do
    [step(result: :key_list_unavailable)]
  end
end
