defmodule Changeling.Registries.FileByIntermediateKey do
  @moduledoc """
  The intermediate key signed the names file.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("intermediate-1", :names, payload(:names))]
    [with_names(names_file(signatures))]
  end
end
