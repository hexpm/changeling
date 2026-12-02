defmodule Changeling.Cases.FileRsaOnly do
  @moduledoc """
  The client doesn't read field 2 for a repository with root keys, so the file
  has no valid signature.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileRsaOnly

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
