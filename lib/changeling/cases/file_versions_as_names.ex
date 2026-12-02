defmodule Changeling.Cases.FileVersionsAsNames do
  @moduledoc """
  The names and versions messages have nearly the same fields. The client
  verifies with the prefix of the resource that it requested, and rejects the
  file.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.NamesAndVersionsSwapped

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
