defmodule Changeling.Cases.FileSeventeenSignatures do
  @moduledoc """
  A file with more than 16 signature entries is signed by no key, so the
  client doesn't accept the valid entry.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileSeventeenSignatures

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
