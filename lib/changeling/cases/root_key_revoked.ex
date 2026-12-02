defmodule Changeling.Cases.RootKeyRevoked do
  @moduledoc """
  The stored intermediate key list revokes root-3, so only root-1 counts as a
  signer of the newer list. The client rejects that list with a warning,
  continues with its stored lists and rejects the file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.RootKeyRevoked

  @impl true
  def steps do
    [step(), step(result: :untrusted_signature, warnings: [:untrusted_key_list])]
  end
end
