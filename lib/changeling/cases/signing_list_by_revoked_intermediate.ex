defmodule Changeling.Cases.SigningListByRevokedIntermediate do
  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListByRevokedIntermediate

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
