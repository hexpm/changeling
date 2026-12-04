defmodule Changeling.Manifest do
  @moduledoc """
  The JSON descriptions of the registries, the cases and the runs.
  """

  alias Changeling.{Cases, Evaluation, Keys, Messages, Registries, Step}

  @doc "All registries, for `GET /registries`."
  def registries(base_url) do
    %{
      repository: Messages.repository(),
      registries: Enum.map(Registries.modules(), &registry(&1, base_url))
    }
  end

  @doc "All cases, for `GET /cases`."
  def cases do
    %{repository: Messages.repository(), cases: Enum.map(Cases.modules(), &test_case/1)}
  end

  @doc "A run, for `POST /runs`."
  def run(id, %{registry: registry, case: test_case, state: state}, base_url) do
    Jason.OrderedObject.new(
      [
        id: id,
        repository: Messages.repository(),
        repository_url: "#{base_url}/runs/#{id}",
        advance_url: "#{base_url}/runs/#{id}/advance",
        state: state,
        registry: registry.__registry__().name
      ] ++ if(test_case, do: [case: test_case(test_case)], else: [])
    )
  end

  @doc "The current state of a run, for `POST /runs/ID/advance`."
  def state(%{case: nil, state: state}), do: Jason.OrderedObject.new(state: state)

  def state(%{case: test_case, state: state}) do
    step = Enum.at(test_case.steps(), state - 1)
    Jason.OrderedObject.new(state: state, step: step(step))
  end

  defp registry(module, base_url) do
    info = module.__registry__()

    Jason.OrderedObject.new(
      name: info.name,
      description: info.description,
      url: "#{base_url}/registries/#{info.name}",
      root_keys: Enum.map(info.root_keys, &Keys.public_pem/1),
      root_threshold: info.root_threshold,
      states: length(Registries.states(module))
    )
  end

  defp test_case(module) do
    info = module.__case__()

    Jason.OrderedObject.new(
      name: info.name,
      description: info.description,
      type: info.type,
      registry: info.registry.__registry__().name,
      requires: info.requires,
      root_keys: Enum.map(info.root_keys, &Keys.public_pem/1),
      root_threshold: info.root_threshold,
      min_version: info.min_version,
      steps: Enum.map(module.steps(), &step/1)
    )
  end

  defp step(%Step{} = step) do
    Jason.OrderedObject.new(
      action: "fetch",
      path: step.fetch,
      result: if(step.result == :ok, do: "ok", else: "error"),
      error: if(step.result == :ok, do: nil, else: step.result),
      warnings: step.warnings,
      wait_seconds: step.wait
    )
  end

  defp step(%Evaluation{} = evaluation) do
    Jason.OrderedObject.new(
      action: "evaluate",
      policy: evaluation.policy,
      package: evaluation.package,
      decisions:
        for {version, decision} <- evaluation.decisions do
          {decision, reasons} =
            case decision do
              :allowed -> {"allowed", []}
              {:blocked, reasons} -> {"blocked", reasons}
            end

          Jason.OrderedObject.new(version: version, decision: decision, reasons: reasons)
        end
    )
  end
end
