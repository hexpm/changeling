defmodule Changeling.Cases.IntermediateListSeventeenSignatures do
  @moduledoc """
  A key list with more than 16 signature entries is signed by no key, so the
  client doesn't count the two entries by root keys.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.IntermediateListSeventeenSignatures

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
