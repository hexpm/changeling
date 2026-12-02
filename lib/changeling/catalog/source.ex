defmodule Changeling.Catalog.Source do
  @moduledoc """
  The source files of a catalog package, for the build tool of the package:
  `"mix"`, `"rebar3"` or `"gleam"`. A package is one module with one function
  that returns its version.
  """

  @doc """
  The files of a release as `{path, contents}`. `dependencies` is a list of
  `%{package: _, app: _, requirement: _, optional: _}`.
  """
  def files("mix", app, version, repository, dependencies) do
    module = Macro.camelize(app)

    deps =
      Enum.map_join(dependencies, ",\n", fn dependency ->
        options =
          ["hex: :#{dependency.package}", "repo: #{inspect(repository)}"] ++
            if(dependency.optional, do: ["optional: true"], else: [])

        "      {:#{dependency.app}, #{inspect(dependency.requirement)}, #{Enum.join(options, ", ")}}"
      end)

    [
      {"mix.exs",
       """
       defmodule #{module}.MixProject do
         use Mix.Project

         def project do
           [app: :#{app}, version: "#{version}", deps: deps()]
         end

         defp deps do
           [
       #{deps}
           ]
         end
       end
       """},
      {"lib/#{app}.ex",
       """
       defmodule #{module} do
         def version, do: "#{version}"
       end
       """}
    ]
  end

  def files("rebar3", app, version, _repository, dependencies) do
    deps = Enum.map_join(dependencies, ", ", &"{#{&1.app}, \"#{&1.requirement}\"}")
    applications = Enum.join(["kernel", "stdlib"] ++ Enum.map(dependencies, & &1.app), ", ")

    [
      {"rebar.config", "{erl_opts, [debug_info]}.\n{deps, [#{deps}]}.\n"},
      {"src/#{app}.app.src",
       """
       {application, #{app}, [
           {description, "A package of the Changeling catalog"},
           {vsn, "#{version}"},
           {registered, []},
           {applications, [#{applications}]},
           {licenses, ["Apache-2.0"]}
       ]}.
       """},
      {"src/#{app}.erl",
       """
       -module(#{app}).

       -export([version/0]).

       version() -> <<"#{version}">>.
       """}
    ]
  end

  def files("gleam", app, version, _repository, dependencies) do
    deps = Enum.map_join(dependencies, "", &"#{&1.app} = \"#{&1.requirement}\"\n")

    [
      {"gleam.toml",
       """
       name = "#{app}"
       version = "#{version}"
       licences = ["Apache-2.0"]
       description = "A package of the Changeling catalog"

       [dependencies]
       #{deps}\
       """},
      {"src/#{app}.gleam",
       """
       pub fn version() -> String {
         "#{version}"
       }
       """}
    ]
  end
end
