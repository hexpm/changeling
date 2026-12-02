defmodule Changeling.Cases.SigningListByRootKey do
  @moduledoc """
  Only an intermediate key signs the signing key list.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListByRootKey

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
