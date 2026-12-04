defmodule Changeling.Case do
  @moduledoc """
  A conformance case: a registry, the configuration of a client, and the
  results that the client must get. Each case is a module in
  `Changeling.Cases`.

      defmodule Changeling.Cases.SigningTooFar do
        @moduledoc "The limit is 60 days after the client's current time."

        use Changeling.Case,
          type: :verification,
          registry: Changeling.Registries.SigningListExpiryTooFar

        @impl true
        def steps do
          [step(result: :key_list_expiry_too_far)]
        end
      end

  The module name gives the name of the case, `signing-list-expiry-too-far`.
  The `@moduledoc` is its description, and says what the client does and why.
  A case without one has the description of its registry.

  A client is configured for the case and has no stored state. It then runs
  the steps in order and keeps its state between them. The case has one step
  for each state of its registry. `use` takes these options:

    * `:type` - what the case tests. `:verification` is the verification of key
      lists, signatures and freshness headers. `:payload` is the check of a
      payload against the repository and the name that the client requested.
      `:policy` is the evaluation of a dependency policy. Its steps are made
      with `evaluate/1`, and it requires the feature `:policies`.
    * `:registry` - the registry module.
    * `:root_keys` and `:root_threshold` - the configuration of the client, if
      it isn't the one of the registry.
    * `:min_version` - the lowest version of the intermediate key list that the
      client accepts. The default is 0.
    * `:requires` - the features that a client needs for the case. A client
      without one of them skips the case. The features are `:freshness` for
      the freshness header, `:policies` for dependency policies,
      `:advisories` for the security advisories of a package and `:cache` for
      cached registry entries that the client uses after a fetch that failed.
      The default is
      `[]`. A policy case always requires `:policies`.
  """

  alias Changeling.{Evaluation, Step}

  @types [:verification, :payload, :policy]

  @doc "The steps of the case."
  @callback steps() :: [Step.t() | Evaluation.t()]

  defmacro __using__(opts) do
    quote do
      @behaviour Changeling.Case

      import Changeling.Case, only: [step: 0, step: 1, evaluate: 1]

      @case_options unquote(opts)
      @before_compile Changeling.Case
    end
  end

  defmacro __before_compile__(env) do
    options = Module.get_attribute(env.module, :case_options)

    Keyword.validate!(options, [
      :type,
      :registry,
      :root_keys,
      :root_threshold,
      :min_version,
      :requires
    ])

    type = Keyword.fetch!(options, :type)
    registry = Keyword.fetch!(options, :registry)

    if type not in @types do
      raise CompileError,
        file: env.file,
        line: env.line,
        description: "the type of a case is one of #{inspect(@types)}"
    end

    quote do
      @doc false
      def __case__ do
        registry = unquote(registry).__registry__()

        %{
          name: unquote(Changeling.Naming.name(env.module)),
          description: unquote(Changeling.Naming.description(env)) || registry.description,
          type: unquote(type),
          registry: unquote(registry),
          root_keys: unquote(options[:root_keys]) || registry.root_keys,
          root_threshold: unquote(options[:root_threshold]) || registry.root_threshold,
          min_version: unquote(Keyword.get(options, :min_version, 0)),
          requires: unquote(requires(type, Keyword.get(options, :requires, [])))
        }
      end
    end
  end

  defp requires(:policy, features), do: Enum.uniq([:policies | features])
  defp requires(_type, features), do: features

  @doc "A step of a case. See `Changeling.Step` for the options."
  def step(opts \\ []), do: struct!(Step, opts)

  @doc "A step of a policy case. See `Changeling.Evaluation` for the options."
  def evaluate(opts), do: struct!(Evaluation, opts)
end
