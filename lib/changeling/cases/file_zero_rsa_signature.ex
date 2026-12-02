defmodule Changeling.Cases.FileZeroRsaSignature do
  @moduledoc """
  The client doesn't read field 2 and accepts the file.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileZeroRsaSignature

  @impl true
  def steps do
    [step()]
  end
end
