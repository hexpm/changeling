defmodule Changeling.CasesTest do
  use ExUnit.Case, async: true

  alias Changeling.Cases

  @base_url "http://localhost:#{Application.compile_env!(:changeling, :port)}"

  @errors ~w(
    key_list_unavailable untrusted_key_list key_list_rollback key_list_conflict
    key_list_expired key_list_expiry_too_far untrusted_signature untrusted_freshness
    freshness_expired cache_expired bad_repo_name
  )

  # hex_core is the client. Every command starts with a key list update, which
  # the specification allows.
  @pull_request_286 "hexpm/hex_core#286 implements this rule"

  @hex_core_gaps Map.new(
                   ~w(
                     file-key-compressed-point freshness-expires-too-far
                     intermediate-list-expiry-too-far intermediate-list-root-compressed-point
                     intermediate-list-too-large intermediate-list-unsigned-older-version
                     root-key-revocation-left-out root-key-revocation-reverted
                     signing-list-too-large
                   ),
                   &{&1, @pull_request_286}
                 )
                 |> Map.put(
                   "file-not-gzip",
                   "hex_repo raises data_error for a registry file that isn't gzip data"
                 )

  # hex_core has no policy evaluation and no cache.
  @features [:freshness]

  for module <- Cases.modules(),
      %{name: name, requires: requires} = module.__case__(),
      requires -- @features == [] do
    if reason = @hex_core_gaps[name], do: @tag(skip: reason)

    test "hex_core gets the expected result for #{name}" do
      {201, run} = post("#{@base_url}/runs?case=#{unquote(name)}")
      %{"repository_url" => url, "advance_url" => advance_url, "case" => test_case} = run

      config =
        Map.merge(:hex_core.default_config(), %{
          repo_name: run["repository"],
          repo_url: url,
          repo_root_keys: test_case["root_keys"],
          repo_root_threshold: test_case["root_threshold"],
          repo_min_key_list_version: test_case["min_version"]
        })

      test_case["steps"]
      |> Enum.with_index(1)
      |> Enum.reduce(config, fn {step, number}, config ->
        if number > 1 do
          assert {200, %{"state" => ^number, "step" => ^step}} = post(advance_url)
        end

        assert step["action"] == "fetch"
        {result, warnings, config} = command(config, step["path"])

        expected =
          case step do
            %{"result" => "ok", "error" => nil} -> :ok
            %{"result" => "error", "error" => error} -> {:error, String.to_atom(error)}
          end

        assert {result, Enum.map(warnings, &Atom.to_string/1)} == {expected, step["warnings"]}
        config
      end)

      assert {409, _body} = post(advance_url)
    end
  end

  describe "GET /cases" do
    setup do
      {:ok, {{_version, 200, _reason}, _headers, body}} =
        :httpc.request(:get, {~c"#{@base_url}/cases", []}, [], body_format: :binary)

      %{"cases" => cases} = Jason.decode!(body)
      %{cases: cases}
    end

    test "every case has a description and known error names", %{cases: cases} do
      for test_case <- cases, test_case["type"] != "policy", step <- test_case["steps"] do
        assert step["error"] in [nil | @errors]
        assert step["warnings"] -- ["root_keys_retiring" | @errors] == []
      end
    end

    test "every error name of the specification has a case", %{cases: cases} do
      used =
        for test_case <- cases, test_case["type"] != "policy", step <- test_case["steps"] do
          [step["error"] | step["warnings"]]
        end

      assert @errors -- List.flatten(used) == []
    end
  end

  describe "policy cases" do
    alias Changeling.Proto.Package.{Package, Policy}
    alias Changeling.Proto.Signed.Signed

    for module <- Cases.modules(), %{name: name, type: :policy} <- [module.__case__()] do
      test "#{name} names a policy and releases that its registry serves" do
        module = unquote(module)
        [repository] = Changeling.Registries.states(module.__case__().registry)

        for evaluation <- module.steps() do
          assert %Policy{name: name} = decode(repository, "policies/#{evaluation.policy}", Policy)
          assert name == evaluation.policy

          package = decode(repository, "packages/#{evaluation.package}", Package)
          versions = Enum.map(package.releases, & &1.version)

          for {version, decision} <- evaluation.decisions do
            assert version in versions
            assert match?(:allowed, decision) or match?({:blocked, [_ | _]}, decision)
          end
        end
      end
    end

    defp decode(repository, path, module) do
      body = Map.fetch!(repository.files, path)
      module.decode(Signed.decode(:zlib.gunzip(body)).payload)
    end
  end

  defp command(config, path) do
    case :hex_repo.update_key_lists(config) do
      {:ok, key_lists, info} ->
        warnings = if info.root_keys_retiring, do: [:root_keys_retiring], else: []
        config = %{config | repo_key_lists: key_lists}
        {fetch(config, path), warnings, config}

      {:error, error} when config.repo_key_lists == :undefined ->
        {{:error, name(error)}, [], config}

      {:error, error} ->
        {fetch(config, path), [name(error)], config}
    end
  end

  defp fetch(config, path) do
    result =
      case path do
        "names" -> :hex_repo.get_names(config)
        "versions" -> :hex_repo.get_versions(config)
        "packages/" <> name -> :hex_repo.get_package(config, name)
        "policies/" <> name -> :hex_repo.get_policy(config, name)
      end

    case result do
      {:ok, {200, _headers, _decoded}} -> :ok
      {:error, error} -> {:error, name(error)}
    end
  end

  defp name({name, _expires_at}), do: name
  defp name(name), do: name

  defp post(url) do
    request = {String.to_charlist(url), [], ~c"application/json", ""}

    {:ok, {{_version, status, _reason}, _headers, body}} =
      :httpc.request(:post, request, [], body_format: :binary)

    {status, Jason.decode!(body)}
  end
end
