defmodule Changeling.Cases.SigningListTooLarge do
  @moduledoc """
  The client rejects a key list file of more than 65,536 bytes uncompressed,
  also with a valid signature.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListTooLarge

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
