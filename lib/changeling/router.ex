defmodule Changeling.Router do
  @moduledoc """
  The routes of the server.

    * `GET /registries` describes the registries.
    * Every path under `/registries/NAME` is a path of the repository of the
      first state of the registry `NAME`.
    * `GET /cases` describes the cases.
    * `POST /runs` starts a run. The query parameter `case` is the name of a
      case, or the query parameter `registry` is the name of a registry.
    * `POST /runs/ID/advance` moves the run `ID` to the next state of its
      registry.
    * Every other path under `/runs/ID` is a path of the repository of the
      run. The router mounts the registry module of the run there.

  The server reads no request body.
  """

  use Plug.Router

  alias Changeling.{Cases, Manifest, Registries, Runs}

  plug(:match)
  plug(:fetch_query_params)
  plug(:dispatch)

  get "/" do
    send_resp(
      conn,
      200,
      "Changeling, a Hex registry conformance server. " <>
        "The registries are at /registries, and the cases are at /cases.\n"
    )
  end

  get "/registries" do
    json(conn, 200, Manifest.registries(base_url(conn)))
  end

  get "/registries/:name/*path" do
    case Registries.find(name) do
      nil -> send_resp(conn, 404, "not found\n")
      module -> Plug.forward(conn, path, module, module.init(state: 1))
    end
  end

  get "/cases" do
    json(conn, 200, Manifest.cases())
  end

  post "/runs" do
    case run_modules(conn.query_params) do
      {:ok, registry, test_case} ->
        id = Runs.start(registry, test_case)
        {:ok, run} = Runs.fetch(id)
        json(conn, 201, Manifest.run(id, run, base_url(conn)))

      :not_found ->
        json(conn, 404, %{error: "there is no case or registry with this name"})

      :error ->
        json(conn, 400, %{error: "the parameter case or registry is missing"})
    end
  end

  post "/runs/:id/advance" do
    case Runs.advance(id) do
      {:ok, run} -> json(conn, 200, Manifest.state(run))
      :done -> json(conn, 409, %{error: "the run is at its last state"})
      :error -> json(conn, 404, %{error: "there is no run with this ID"})
    end
  end

  get "/runs/:id/*path" do
    case Runs.fetch(id) do
      {:ok, %{registry: module, state: state}} ->
        Plug.forward(conn, path, module, module.init(state: state))

      :error ->
        send_resp(conn, 404, "not found\n")
    end
  end

  match _ do
    send_resp(conn, 404, "not found\n")
  end

  defp run_modules(%{"case" => name}) when is_binary(name) do
    case Cases.find(name) do
      nil -> :not_found
      module -> {:ok, module.__case__().registry, module}
    end
  end

  defp run_modules(%{"registry" => name}) when is_binary(name) do
    case Registries.find(name) do
      nil -> :not_found
      module -> {:ok, module, nil}
    end
  end

  defp run_modules(_params), do: :error

  defp json(conn, status, body) do
    conn
    |> put_resp_content_type("application/json")
    |> send_resp(status, Jason.encode!(body, pretty: true))
  end

  defp base_url(conn), do: "#{conn.scheme}://#{conn.host}:#{conn.port}"
end
