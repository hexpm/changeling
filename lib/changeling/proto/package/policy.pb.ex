defmodule Changeling.Proto.Package.Visibility do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "Visibility",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :VISIBILITY_PRIVATE, 0
  field :VISIBILITY_PUBLIC, 1
end

defmodule Changeling.Proto.Package.OverrideAction do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "OverrideAction",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :OVERRIDE_ACTION_ALLOW, 0
  field :OVERRIDE_ACTION_DENY, 1
  field :OVERRIDE_ACTION_ADVISORY, 2
  field :OVERRIDE_ACTION_RETIREMENT, 3
  field :OVERRIDE_ACTION_COOLDOWN, 4
end

defmodule Changeling.Proto.Package.Policy do
  @moduledoc false

  use Protobuf, full_name: "Policy", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :repository, 1, required: true, type: :string
  field :name, 2, required: true, type: :string
  field :description, 3, optional: true, type: :string
  field :visibility, 4, required: true, type: Changeling.Proto.Package.Visibility, enum: true
  field :repositories, 5, repeated: true, type: Changeling.Proto.Package.RepositoryPolicy
end

defmodule Changeling.Proto.Package.RepositoryPolicy do
  @moduledoc false

  use Protobuf,
    full_name: "RepositoryPolicy",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :repository, 1, required: true, type: :string
  field :restriction, 2, optional: true, type: Changeling.Proto.Package.Restriction
  field :overrides, 3, repeated: true, type: Changeling.Proto.Package.Override
end

defmodule Changeling.Proto.Package.Restriction do
  @moduledoc false

  use Protobuf, full_name: "Restriction", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :advisory_min_severity, 1,
    optional: true,
    type: Changeling.Proto.Package.AdvisorySeverity,
    json_name: "advisoryMinSeverity",
    enum: true

  field :retirement_reasons, 2,
    repeated: true,
    type: Changeling.Proto.Package.RetirementReason,
    json_name: "retirementReasons",
    enum: true,
    packed: true,
    deprecated: false

  field :cooldown, 3, optional: true, type: :string
end

defmodule Changeling.Proto.Package.PackageRef do
  @moduledoc false

  use Protobuf, full_name: "PackageRef", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :package, 1, required: true, type: :string
  field :requirement, 2, optional: true, type: :string
end

defmodule Changeling.Proto.Package.Override do
  @moduledoc false

  use Protobuf, full_name: "Override", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :action, 1, required: true, type: Changeling.Proto.Package.OverrideAction, enum: true
  field :ref, 2, required: true, type: Changeling.Proto.Package.PackageRef
  field :advisory_id, 3, optional: true, type: :string, json_name: "advisoryId"

  field :retirement_reason, 4,
    optional: true,
    type: Changeling.Proto.Package.RetirementReason,
    json_name: "retirementReason",
    enum: true

  field :comment, 5, optional: true, type: :string
end
