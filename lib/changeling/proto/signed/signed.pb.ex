defmodule Changeling.Proto.Signed.KeyAlgorithm do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "KeyAlgorithm",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :KEY_ALGORITHM_UNSPECIFIED, 0
  field :KEY_ALGORITHM_ECDSA_P256_SHA256, 1
  field :KEY_ALGORITHM_ECDSA_P384_SHA384, 2
end

defmodule Changeling.Proto.Signed.KeyStatus do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "KeyStatus",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :KEY_STATUS_UNSPECIFIED, 0
  field :KEY_ACTIVE, 1
  field :KEY_RETIRING, 2
  field :KEY_REVOKED, 3
end

defmodule Changeling.Proto.Signed.Signed do
  @moduledoc false

  use Protobuf, full_name: "Signed", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :payload, 1, required: true, type: :bytes
  field :signature, 2, optional: true, type: :bytes
  field :signatures, 3, repeated: true, type: Changeling.Proto.Signed.Signature
end

defmodule Changeling.Proto.Signed.Signature do
  @moduledoc false

  use Protobuf, full_name: "Signature", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :key_id, 1, required: true, type: :bytes, json_name: "keyId"
  field :signature, 2, required: true, type: :bytes
end

defmodule Changeling.Proto.Signed.SignedKeys do
  @moduledoc false

  use Protobuf, full_name: "SignedKeys", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :payload, 1, required: true, type: :bytes
  field :signatures, 2, repeated: true, type: Changeling.Proto.Signed.Signature
end

defmodule Changeling.Proto.Signed.SigningKeys do
  @moduledoc false

  use Protobuf, full_name: "SigningKeys", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :version, 1, required: true, type: :uint64
  field :expires_at, 2, required: true, type: :int64, json_name: "expiresAt"

  field :signing_keys, 3,
    repeated: true,
    type: Changeling.Proto.Signed.Key,
    json_name: "signingKeys"

  field :freshness_keys, 4,
    repeated: true,
    type: Changeling.Proto.Signed.Key,
    json_name: "freshnessKeys"
end

defmodule Changeling.Proto.Signed.IntermediateKeys do
  @moduledoc false

  use Protobuf,
    full_name: "IntermediateKeys",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto2

  field :version, 1, required: true, type: :uint64
  field :expires_at, 2, required: true, type: :int64, json_name: "expiresAt"

  field :intermediate_keys, 3,
    repeated: true,
    type: Changeling.Proto.Signed.Key,
    json_name: "intermediateKeys"

  field :root_keys, 4, repeated: true, type: Changeling.Proto.Signed.Key, json_name: "rootKeys"

  field :min_signing_keys_version, 5,
    optional: true,
    type: :uint64,
    json_name: "minSigningKeysVersion"
end

defmodule Changeling.Proto.Signed.Key do
  @moduledoc false

  use Protobuf, full_name: "Key", protoc_gen_elixir_version: "0.17.1", syntax: :proto2

  field :algorithm, 1, optional: true, type: Changeling.Proto.Signed.KeyAlgorithm, enum: true
  field :public_key, 2, required: true, type: :bytes, json_name: "publicKey"
  field :status, 3, optional: true, type: Changeling.Proto.Signed.KeyStatus, enum: true
  field :retires_at, 4, optional: true, type: :int64, json_name: "retiresAt"
end
