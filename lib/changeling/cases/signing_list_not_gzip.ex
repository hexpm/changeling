defmodule Changeling.Cases.SigningListNotGzip do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListNotGzip

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
