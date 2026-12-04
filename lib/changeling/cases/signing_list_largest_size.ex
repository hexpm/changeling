defmodule Changeling.Cases.SigningListLargestSize do
  @moduledoc """
  A key list file can be 65,536 bytes uncompressed.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListLargestSize

  @impl true
  def steps do
    [step()]
  end
end
