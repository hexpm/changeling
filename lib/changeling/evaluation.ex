defmodule Changeling.Evaluation do
  @moduledoc """
  One step of a policy case. The client fetches the policy `policy` and the
  package `package`, and evaluates the policy for releases of the package at
  the current time.

  `decisions` has the expected decision for each of those releases, as
  `{version, :allowed}` or `{version, {:blocked, reasons}}`. A reason is
  `:advisory`, `:retirement`, `:cooldown` or `:override_deny`. The order of
  the reasons has no meaning.
  """

  @type reason() :: :advisory | :retirement | :cooldown | :override_deny
  @type decision() :: {String.t(), :allowed | {:blocked, [reason()]}}
  @type t() :: %__MODULE__{policy: String.t(), package: String.t(), decisions: [decision()]}

  @enforce_keys [:policy, :package, :decisions]
  defstruct [:policy, :package, :decisions]
end
