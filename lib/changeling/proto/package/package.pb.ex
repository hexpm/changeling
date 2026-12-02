defmodule Changeling.Proto.Package.RetirementReason do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "RetirementReason",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :RETIRED_OTHER, 0
  field :RETIRED_INVALID, 1
  field :RETIRED_SECURITY, 2
  field :RETIRED_DEPRECATED, 3
  field :RETIRED_RENAMED, 4
end

defmodule Changeling.Proto.Package.AdvisorySeverity do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "AdvisorySeverity",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :SEVERITY_NONE, 0
  field :SEVERITY_LOW, 1
  field :SEVERITY_MEDIUM, 2
  field :SEVERITY_HIGH, 3
  field :SEVERITY_CRITICAL, 4
end

defmodule Changeling.Proto.Package.Package do
  @moduledoc false

  use Protobuf, full_name: "Package", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :releases, 1, repeated: true, type: Changeling.Proto.Package.Release
  field :name, 2, required: true, type: :string
  field :repository, 3, required: true, type: :string
  field :advisories, 4, repeated: true, type: Changeling.Proto.Package.SecurityAdvisory
end

defmodule Changeling.Proto.Package.Release do
  @moduledoc false

  use Protobuf, full_name: "Release", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :version, 1, required: true, type: :string
  field :inner_checksum, 2, required: true, type: :bytes, json_name: "innerChecksum"
  field :dependencies, 3, repeated: true, type: Changeling.Proto.Package.Dependency
  field :retired, 4, optional: true, type: Changeling.Proto.Package.RetirementStatus
  field :outer_checksum, 5, optional: true, type: :bytes, json_name: "outerChecksum"
  field :advisory_indexes, 6, repeated: true, type: :uint32, json_name: "advisoryIndexes"

  field :published_at, 7,
    optional: true,
    type: Changeling.Proto.Package.Timestamp,
    json_name: "publishedAt"
end

defmodule Changeling.Proto.Package.RetirementStatus do
  @moduledoc false

  use Protobuf,
    full_name: "RetirementStatus",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :reason, 1, required: true, type: Changeling.Proto.Package.RetirementReason, enum: true
  field :message, 2, optional: true, type: :string
end

defmodule Changeling.Proto.Package.SecurityAdvisory do
  @moduledoc false

  use Protobuf,
    full_name: "SecurityAdvisory",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :id, 1, required: true, type: :string
  field :summary, 2, required: true, type: :string
  field :html_url, 3, required: true, type: :string, json_name: "htmlUrl"
  field :severity, 4, optional: true, type: Changeling.Proto.Package.AdvisorySeverity, enum: true
  field :cvss_score, 5, optional: true, type: :float, json_name: "cvssScore"
  field :api_url, 6, required: true, type: :string, json_name: "apiUrl"
  field :aliases, 7, repeated: true, type: :string
end

defmodule Changeling.Proto.Package.Dependency do
  @moduledoc false

  use Protobuf, full_name: "Dependency", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :package, 1, required: true, type: :string
  field :requirement, 2, required: true, type: :string
  field :optional, 3, optional: true, type: :bool
  field :app, 4, optional: true, type: :string
  field :repository, 5, optional: true, type: :string
end

defmodule Changeling.Proto.Package.Timestamp do
  @moduledoc false

  use Protobuf, full_name: "Timestamp", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :seconds, 1, required: true, type: :int64
  field :nanos, 2, required: true, type: :int32
end
