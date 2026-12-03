defmodule Changeling.Cases.FileSixteenSignatures do
  @moduledoc """
  A file can have 16 signature entries. The client accepts the valid one.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileSixteenSignatures

  @impl true
  def steps do
    [step()]
  end
end
