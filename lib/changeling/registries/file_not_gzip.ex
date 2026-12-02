defmodule Changeling.Registries.FileNotGzip do
  @moduledoc """
  The names file isn't gzip data.
  """

  use Changeling.Registry

  @impl true
  def states do
    [with_names("not gzip")]
  end
end
