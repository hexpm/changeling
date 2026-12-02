defmodule Changeling.CaseTest do
  use ExUnit.Case, async: true

  alias Changeling.{Cases, Registries}

  test "a case takes its name from the module and its description from the moduledoc" do
    assert %{name: "signing-list-expiry-too-far", description: description} =
             Cases.SigningListExpiryTooFar.__case__()

    assert description == "The limit is 60 days after the client's current time."
  end

  test "a case without a moduledoc has the description of its registry" do
    assert Cases.FileNotGzip.__case__().description ==
             Registries.FileNotGzip.__registry__().description
  end

  test "a case has the configuration of its registry, or the one given to use" do
    assert %{
             type: :verification,
             registry: Registries.Valid,
             root_keys: ["root-1", "root-2"],
             root_threshold: 2,
             min_version: 0,
             requires: []
           } = Cases.ValidNames.__case__()

    assert %{root_keys: ["root-1", "root-2", "root-3"]} =
             Cases.IntermediateListByTwoOfThreeRoots.__case__()

    assert %{root_keys: ["root-2", "root-3"]} = Cases.IntermediateListRootNotConfigured.__case__()
    assert %{root_threshold: 1} = Cases.IntermediateListThresholdOne.__case__()
    assert %{min_version: 2} = Cases.IntermediateListBelowMinVersion.__case__()
    assert %{requires: [:freshness]} = Cases.FreshnessExpired.__case__()
    assert %{type: :payload} = Cases.PayloadOtherNamePackage.__case__()
  end

  test "a registry without a moduledoc doesn't compile" do
    assert_raise CompileError, ~r/needs a @moduledoc/, fn ->
      Code.compile_string("""
      defmodule Changeling.CaseTest.NoDescription do
        use Changeling.Registry

        def states, do: []
      end
      """)
    end
  end

  test "a case with an unknown type doesn't compile" do
    assert_raise CompileError, ~r/the type of a case/, fn ->
      Code.compile_string("""
      defmodule Changeling.CaseTest.UnknownType do
        @moduledoc "A case."
        use Changeling.Case, type: :other, registry: Changeling.Registries.Valid

        def steps, do: []
      end
      """)
    end
  end

  test "every module in the cases and registries directories is one" do
    assert length(Path.wildcard("lib/changeling/cases/*.ex")) == length(Cases.modules())

    assert length(Path.wildcard("lib/changeling/registries/*.ex")) ==
             length(Registries.modules())
  end

  test "a registry takes its name from the module and has a configuration" do
    assert %{name: "valid", root_keys: ["root-1", "root-2"], root_threshold: 2} =
             Registries.Valid.__registry__()

    assert %{root_keys: ["root-1", "root-2", "root-3"]} =
             Registries.RootKeyRevoked.__registry__()
  end

  test "every registry has a case" do
    used = MapSet.new(Cases.modules(), & &1.__case__().registry)
    assert Enum.reject(Registries.modules(), &(&1 in used)) == []
  end
end
