defmodule Changeling.Runs do
  @moduledoc """
  The runs of the registries. A run is one pass of a client through the
  states of a registry, for a case or without one. It has an ID, which is the
  path of its repository, and a current state.

  The runs are in memory. The server keeps them until it stops.
  """

  use Agent

  alias Changeling.Registries

  @type run() :: %{registry: module(), case: module() | nil, state: pos_integer()}

  def start_link(_opts), do: Agent.start_link(fn -> %{} end, name: __MODULE__)

  @doc """
  Starts a run of the registry `registry` at its first state and returns the
  ID. `test_case` is the case module of the run, or nil.
  """
  def start(registry, test_case \\ nil) do
    id = Base.encode16(:crypto.strong_rand_bytes(8), case: :lower)
    Agent.update(__MODULE__, &Map.put(&1, id, %{registry: registry, case: test_case, state: 1}))
    id
  end

  @doc "The run with the given ID."
  def fetch(id), do: Agent.get(__MODULE__, &Map.fetch(&1, id))

  @doc """
  Moves a run to its next state and returns the run. Returns `:done` for a run
  that is at its last state.
  """
  def advance(id) do
    Agent.get_and_update(__MODULE__, fn runs ->
      case Map.fetch(runs, id) do
        {:ok, %{registry: registry, state: state} = run} ->
          if state < length(Registries.states(registry)) do
            run = %{run | state: state + 1}
            {{:ok, run}, Map.put(runs, id, run)}
          else
            {:done, runs}
          end

        :error ->
          {:error, runs}
      end
    end)
  end
end
