defmodule Changeling.Cases.SigningListByRetiringIntermediate do
  @moduledoc """
  KEY_RETIRING makes only a root key usable, so the intermediate key isn't
  usable.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListByRetiringIntermediate

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
