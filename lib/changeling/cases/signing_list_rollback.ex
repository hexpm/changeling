defmodule Changeling.Cases.SigningListRollback do
  @moduledoc """
  The client rejects the older signing key list with a warning, continues with
  its stored list and rejects the file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListRollback

  @impl true
  def steps do
    [step(), step(result: :untrusted_signature, warnings: [:key_list_rollback])]
  end
end
