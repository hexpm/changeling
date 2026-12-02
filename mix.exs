defmodule Changeling.MixProject do
  use Mix.Project

  def project do
    [
      app: :changeling,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      releases: [changeling: [include_executables_for: [:unix]]]
    ]
  end

  def application do
    [
      extra_applications: [:logger, :crypto, :public_key, :inets],
      mod: {Changeling.Application, []}
    ]
  end

  defp deps do
    [
      {:bandit, "~> 1.15"},
      {:plug, "~> 1.20"},
      {:jason, "~> 1.4"},
      {:protobuf, "~> 0.17"},
      {:hex_core, github: "hexpm/hex_core", branch: "main", only: :test}
    ]
  end
end
