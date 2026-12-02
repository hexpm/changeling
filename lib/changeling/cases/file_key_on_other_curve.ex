defmodule Changeling.Cases.FileKeyOnOtherCurve do
  @moduledoc """
  The key isn't on the curve of its algorithm, so its signature entry isn't
  valid.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.FileKeyOnOtherCurve

  @impl true
  def steps do
    [step(result: :untrusted_signature)]
  end
end
