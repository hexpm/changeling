defmodule Changeling.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    Changeling.Registries.load()
    Changeling.Cases.validate!()

    port = Application.fetch_env!(:changeling, :port)
    # The files are gzip data already. A compressed response would change the
    # body that a client hashes for its ETag.
    children = [
      Changeling.Runs,
      {Bandit, plug: Changeling.Router, port: port, http_options: [compress: false]}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Changeling.Supervisor)
  end
end
