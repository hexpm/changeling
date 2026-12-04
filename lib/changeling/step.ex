defmodule Changeling.Step do
  @moduledoc """
  One step of a case. The client fetches the registry file `fetch` in a new
  command, from the state of the registry with the number of the step.

  `result` is `:ok`, or the name of the error that makes the command fail.
  `warnings` are the errors and warnings that the client reports and
  continues after. `wait` is the number of seconds that the client waits
  before the step.
  """

  @type t() :: %__MODULE__{
          fetch: String.t(),
          result: :ok | atom(),
          warnings: [atom()],
          wait: non_neg_integer()
        }

  defstruct fetch: "names", result: :ok, warnings: [], wait: 0
end
