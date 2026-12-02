defmodule Changeling.Cases.SigningKeyReplaced do
  @moduledoc """
  The client updates its key lists when it sees a file by a key that it
  doesn't know, and accepts the file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningKeyReplaced

  @impl true
  def steps do
    [step(), step()]
  end
end
