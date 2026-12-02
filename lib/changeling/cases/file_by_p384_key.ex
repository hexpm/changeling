defmodule Changeling.Cases.FileByP384Key do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileByP384Key

  @impl true
  def steps do
    [step()]
  end
end
