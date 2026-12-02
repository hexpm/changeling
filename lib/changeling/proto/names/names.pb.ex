defmodule Changeling.Proto.Names.Names do
  @moduledoc false

  use Protobuf, full_name: "Names", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :packages, 1, repeated: true, type: Changeling.Proto.Names.Package
  field :repository, 2, required: true, type: :string
end

defmodule Changeling.Proto.Names.Package do
  @moduledoc false

  use Protobuf, full_name: "Package", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :name, 1, required: true, type: :string

  field :updated_at, 3,
    optional: true,
    type: Changeling.Proto.Names.Timestamp,
    json_name: "updatedAt"
end

defmodule Changeling.Proto.Names.Timestamp do
  @moduledoc false

  use Protobuf, full_name: "Timestamp", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :seconds, 1, required: true, type: :int64
  field :nanos, 2, required: true, type: :int32
end
