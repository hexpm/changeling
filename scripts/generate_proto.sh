#!/bin/sh
# Generates lib/changeling/proto from the schemas of hexpm/specifications.
# Needs protoc.
#
#   scripts/generate_proto.sh ../specifications
set -eu

spec="${1:?give the path of a hexpm/specifications checkout}/registry"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/lib/changeling/proto"

cd "$root"
mix deps.compile protobuf
rm -rf "$out"

# The schemas have no package, and more than one of them defines Package. Each
# call puts its messages under a module of their own. policy.proto imports
# package.proto, so those two share a module.
generate() {
  prefix="$1"
  shift
  protoc \
    --plugin=protoc-gen-elixir="$root/scripts/protoc-gen-elixir" \
    --elixir_out="$root/lib" \
    --elixir_opt=package_prefix="changeling.proto.$prefix" \
    --proto_path="$spec" \
    "$@"
}

generate signed signed.proto
generate names names.proto
generate versions versions.proto
generate package package.proto policy.proto

mix format "$out/**/*.ex"
