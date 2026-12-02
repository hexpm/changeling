defmodule Changeling.Cases do
  @moduledoc """
  The case modules of the application.
  """

  alias Changeling.{Evaluation, Registries, Step}

  @doc """
  Checks every case: it has one step for each state of its registry, and its
  steps are the ones of its type.
  """
  def validate! do
    for module <- modules() do
      %{name: name, type: type, registry: registry} = module.__case__()
      steps = module.steps()
      states = length(Registries.states(registry))

      if length(steps) != states do
        raise "the case #{name} has #{length(steps)} steps, and its registry has #{states} states"
      end

      if not Enum.all?(steps, &step_of_type?(&1, type)) do
        raise "the case #{name} has a step that isn't one of the type #{type}"
      end
    end

    :ok
  end

  defp step_of_type?(%Evaluation{}, :policy), do: true
  defp step_of_type?(%Step{}, type) when type in [:verification, :payload], do: true
  defp step_of_type?(_step, _type), do: false

  @doc "The case modules, in the order of their names."
  def modules, do: Changeling.Modules.exporting(:__case__)

  @doc "The module of the case `name`, or nil."
  def find(name), do: Enum.find(modules(), &(&1.__case__().name == name))
end
