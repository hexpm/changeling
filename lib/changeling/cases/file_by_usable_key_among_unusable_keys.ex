defmodule Changeling.Cases.FileByUsableKeyAmongUnusableKeys do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileByUsableKeyAmongUnusableKeys

  @impl true
  def steps do
    [step()]
  end
end
