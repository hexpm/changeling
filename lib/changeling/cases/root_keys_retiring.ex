defmodule Changeling.Cases.RootKeysRetiring do
  @moduledoc """
  The client is configured with root-1 and root-2. It accepts both lists,
  because a retiring root key still signs, and it warns after each key list
  update.
  """

  use Changeling.Case, type: :verification, registry: Changeling.Registries.RootKeysRetiring

  @impl true
  def steps do
    [step(warnings: [:root_keys_retiring]), step(warnings: [:root_keys_retiring])]
  end
end
