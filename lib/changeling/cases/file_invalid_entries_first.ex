defmodule Changeling.Cases.FileInvalidEntriesFirst do
  @moduledoc """
  The client ignores the four signature entries that aren't valid and accepts
  the fifth.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.FileInvalidEntriesFirst

  @impl true
  def steps do
    [step()]
  end
end
