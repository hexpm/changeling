defmodule Changeling.Cases.FileManyEmptySignatures do
  @moduledoc """
  The client counts the signature entries on the encoded bytes before it
  decodes them. A message with more than 16 costs no more than reading it.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileManyEmptySignatures

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
