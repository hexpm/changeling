defmodule Changeling.Registries.Valid do
  @moduledoc """
  A repository that a client accepts: key lists by the root keys, registry
  files by an active signing key, and a freshness header for each response.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository()]
  end
end
