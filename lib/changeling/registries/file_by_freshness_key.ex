defmodule Changeling.Registries.FileByFreshnessKey do
  @moduledoc """
  A freshness key signed the names file.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("freshness-1", :names, payload(:names))]
    [with_names(names_file(signatures))]
  end
end
