defmodule Changeling.Modules do
  @moduledoc false

  @doc """
  The modules of the application that export `function/0`, in the order of the
  name that the function returns.
  """
  def exporting(function) do
    {:ok, modules} = :application.get_key(:changeling, :modules)

    modules
    |> Enum.filter(&(Code.ensure_loaded?(&1) and function_exported?(&1, function, 0)))
    |> Enum.sort_by(&apply(&1, function, []).name)
  end
end
