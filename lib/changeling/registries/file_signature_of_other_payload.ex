defmodule Changeling.Registries.FileSignatureOfOtherPayload do
  @moduledoc """
  The signature of the names file is over the payload of the versions file.
  """

  use Changeling.Registry

  @impl true
  def states do
    signatures = [signature("signing-1", :names, payload(:versions))]
    [with_names(names_file(signatures))]
  end
end
