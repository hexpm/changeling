defmodule Changeling.Cases.SigningListNotProtobuf do
  use Changeling.Case, type: :verification, registry: Changeling.Registries.SigningListNotProtobuf

  @impl true
  def steps do
    [step(result: :untrusted_key_list)]
  end
end
