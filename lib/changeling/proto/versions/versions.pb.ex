defmodule Changeling.Proto.Versions.Versions do
  @moduledoc false

  use Protobuf, full_name: "Versions", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :packages, 1, repeated: true, type: Changeling.Proto.Versions.Package
  field :repository, 2, required: true, type: :string
end

defmodule Changeling.Proto.Versions.Package do
  @moduledoc false

  use Protobuf, full_name: "Package", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :name, 1, required: true, type: :string
  field :versions, 2, repeated: true, type: :string
  field :retired, 3, repeated: true, type: :int32, packed: true, deprecated: false

  field :with_advisories, 5,
    repeated: true,
    type: :int32,
    json_name: "withAdvisories",
    packed: true,
    deprecated: false
end
