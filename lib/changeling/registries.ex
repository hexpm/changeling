defmodule Changeling.Registries do
  @moduledoc """
  The registry modules of the application, and their states.

  The server builds the states of every registry one time, when it starts.
  Every expiry in a state is relative to that time.
  """

  alias Changeling.Repository

  @doc "Builds the states of every registry."
  def load do
    :persistent_term.put({__MODULE__, :started_at}, System.os_time(:second))

    for module <- modules() do
      [%Repository{} | _rest] = states = module.states()
      :persistent_term.put({__MODULE__, module}, states)
    end

    :ok
  end

  @doc "The time at which the server built the states, in Unix seconds."
  def started_at, do: :persistent_term.get({__MODULE__, :started_at})

  @doc "The registry modules, in the order of their names."
  def modules, do: Changeling.Modules.exporting(:__registry__)

  @doc "The module of the registry `name`, or nil."
  def find(name), do: Enum.find(modules(), &(&1.__registry__().name == name))

  def states(module), do: :persistent_term.get({__MODULE__, module})
end
