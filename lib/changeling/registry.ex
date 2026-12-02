defmodule Changeling.Registry do
  @moduledoc """
  A registry that the server serves. Each registry is a module in
  `Changeling.Registries`.

      defmodule Changeling.Registries.SigningListExpiryTooFar do
        @moduledoc "The signing key list expires 120 days after the server started."

        use Changeling.Registry

        @impl true
        def states do
          [repository(signing: signing_key_list(expires_at: now() + days(120)))]
        end
      end

  The module name gives the name of the registry,
  `signing-list-expiry-too-far`. The `@moduledoc` is its description, and says
  what the repository serves.

  A registry has one or more states. Each state is a repository. A registry
  with more than one state changes between the commands of a client, for
  example to a newer key list. `use` takes these options, which say how a
  client is configured for the registry:

    * `:root_keys` - the names of the root keys. The default is
      `["root-1", "root-2"]`.
    * `:root_threshold` - the number of root keys that have to sign the
      intermediate key list. The default is 2.

  A registry module is a `Plug.Router`. The router of the server mounts it
  with the number of the state to serve in the `:state` option. A request that
  no route of the module matches gets the file of the repository of that
  state.

  A registry adds a route for a response that a repository can't describe.
  The path of a route is relative to the repository, and `state/1` returns
  the number of the state:

      get "/keys/signing" do
        send_resp(conn, 500, "")
      end

  The functions of `Changeling.Fixtures` are imported. The messages
  `Changeling.Proto.Signed.Key` and `Changeling.Proto.Signed.Signature` have
  the aliases `Key` and `Signature`.
  """

  alias Changeling.{Registries, Repository}

  @doc """
  The states of the registry. The server calls this one time, when it starts.
  """
  @callback states() :: [Repository.t()]

  defmacro __using__(opts) do
    quote do
      @behaviour Changeling.Registry

      # Plug.Router doesn't compile a module without a route. This callback
      # adds the route for the files of the repository, so it is registered
      # before Plug.Router registers its own.
      @registry_options unquote(opts)
      @before_compile Changeling.Registry

      use Plug.Router

      import Changeling.Fixtures
      import Changeling.Registry, only: [state: 1]

      alias Changeling.Proto.Signed.{Key, Signature}

      plug(:match)
      plug(:dispatch)

      def call(conn, opts) do
        conn
        |> Plug.Conn.put_private(:changeling_state, Keyword.fetch!(opts, :state))
        |> super(opts)
      end

      defoverridable call: 2
    end
  end

  defmacro __before_compile__(env) do
    options = Module.get_attribute(env.module, :registry_options)
    Keyword.validate!(options, [:root_keys, :root_threshold])

    quote do
      match _ do
        Changeling.Registry.serve(__MODULE__, var!(conn))
      end

      @doc false
      def __registry__ do
        %{
          name: unquote(Changeling.Naming.name(env.module)),
          description: unquote(Changeling.Naming.description!(env)),
          root_keys: unquote(Keyword.get(options, :root_keys, ["root-1", "root-2"])),
          root_threshold: unquote(Keyword.get(options, :root_threshold, 2))
        }
      end
    end
  end

  @doc "The number of the state that a request is for."
  def state(conn), do: conn.private.changeling_state

  @doc "Sends the file of the repository of the request's state, or a `404` response."
  def serve(module, conn) do
    %Repository{} = repository = Enum.at(Registries.states(module), state(conn) - 1)
    Repository.serve(conn, repository, Enum.join(conn.path_info, "/"))
  end
end
