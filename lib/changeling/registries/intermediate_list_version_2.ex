defmodule Changeling.Registries.IntermediateListVersion2 do
  @moduledoc """
  The intermediate key list has version 2.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(intermediate: intermediate_key_list(version: 2))]
  end
end
