defmodule Changeling.Naming do
  @moduledoc false

  @doc "The name of a registry or a case: `NamesValid` gives `names-valid`."
  def name(module) do
    module
    |> Module.split()
    |> List.last()
    |> Macro.underscore()
    |> String.replace("_", "-")
  end

  @doc "The `@moduledoc` of the module that compiles in `env`, on one line, or nil."
  def description(env) do
    case Module.get_attribute(env.module, :moduledoc) do
      {_line, doc} when is_binary(doc) -> doc |> String.split() |> Enum.join(" ")
      _other -> nil
    end
  end

  @doc "Like `description/1`. A module without a `@moduledoc` doesn't compile."
  def description!(env) do
    description(env) ||
      raise CompileError,
        file: env.file,
        line: env.line,
        description: "the module needs a @moduledoc, which is its description"
  end
end
