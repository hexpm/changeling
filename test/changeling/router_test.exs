defmodule Changeling.RouterTest do
  use ExUnit.Case, async: true

  import Plug.Test
  import Plug.Conn

  alias Changeling.Router

  defp call(conn), do: Router.call(conn, Router.init([]))

  defp start_run(name) do
    conn = call(conn(:post, "/runs?case=#{name}"))
    assert conn.status == 201
    Jason.decode!(conn.resp_body)
  end

  test "describes the cases" do
    conn = call(conn(:get, "/cases"))
    assert conn.status == 200

    assert %{"repository" => "changeling", "cases" => [first | _rest]} =
             Jason.decode!(conn.resp_body)

    assert %{
             "name" => _name,
             "type" => "verification",
             "registry" => _registry,
             "root_keys" => [_key | _keys],
             "steps" => [%{"action" => "fetch", "path" => _path} | _steps]
           } = first
  end

  test "describes the registries" do
    conn = call(conn(:get, "/registries"))
    assert conn.status == 200
    assert %{"registries" => registries} = Jason.decode!(conn.resp_body)

    assert %{"url" => url, "root_keys" => [_first, _second], "root_threshold" => 2, "states" => 1} =
             Enum.find(registries, &(&1["name"] == "valid"))

    assert String.ends_with?(url, "/registries/valid")
  end

  test "serves the first state of a registry without a run" do
    assert call(conn(:get, "/registries/valid/names")).status == 200
    assert call(conn(:get, "/registries/valid/keys/signing")).status == 200
    assert call(conn(:get, "/registries/unknown/names")).status == 404
  end

  test "starts a run of a registry without a case" do
    conn = call(conn(:post, "/runs?registry=signing-key-replaced"))
    assert conn.status == 201
    run = Jason.decode!(conn.resp_body)
    assert %{"id" => id, "registry" => "signing-key-replaced", "state" => 1} = run
    refute Map.has_key?(run, "case")

    conn = call(conn(:post, "/runs/#{id}/advance"))
    assert conn.status == 200
    assert Jason.decode!(conn.resp_body) == %{"state" => 2}
    assert call(conn(:post, "/runs/#{id}/advance")).status == 409
  end

  test "starts a run with a repository URL and the case" do
    run = start_run("signing-list-rollback")

    assert %{
             "id" => id,
             "state" => 1,
             "repository" => "changeling",
             "registry" => "signing-list-rollback"
           } = run

    assert String.ends_with?(run["repository_url"], "/runs/#{id}")
    assert String.ends_with?(run["advance_url"], "/runs/#{id}/advance")
    assert %{"name" => "signing-list-rollback", "steps" => [_first, _second]} = run["case"]
  end

  test "doesn't read the body of a request" do
    conn =
      conn(:post, "/runs", Jason.encode!(%{case: "valid-names"}))
      |> put_req_header("content-type", "application/json")
      |> call()

    assert conn.status == 400
  end

  test "a route of a registry module answers in the place of the repository" do
    assert call(conn(:get, "/registries/signing-list-server-error/keys/signing")).status == 500

    assert call(conn(:get, "/registries/signing-list-server-error/keys/intermediate")).status ==
             200

    %{"id" => id} = start_run("signing-list-server-error")
    assert call(conn(:get, "/runs/#{id}/keys/signing")).status == 500
    assert call(conn(:get, "/runs/#{id}/names")).status == 200
  end

  test "serves a tarball of the catalog without a freshness header" do
    conn = call(conn(:get, "/registries/catalog/tarballs/anvil-1.0.0.tar"))
    assert conn.status == 200
    assert get_resp_header(conn, "x-hex-freshness") == []
    assert [_etag] = get_resp_header(conn, "etag")
    assert call(conn(:get, "/registries/catalog/tarballs/anvil-9.9.9.tar")).status == 404
    assert call(conn(:get, "/registries/valid/tarballs/ecto-3.0.0.tar")).status == 404
  end

  test "doesn't start a run without a case or for an unknown case" do
    assert call(conn(:post, "/runs")).status == 400
    assert call(conn(:post, "/runs?case=unknown")).status == 404
    assert call(conn(:post, "/runs?registry=unknown")).status == 404
  end

  test "serves the repository of the current step at the URL of the run" do
    %{"id" => id} = start_run("signing-key-replaced")
    first = call(conn(:get, "/runs/#{id}/keys/signing")).resp_body

    conn = call(conn(:post, "/runs/#{id}/advance"))
    assert conn.status == 200

    assert %{
             "state" => 2,
             "step" => %{
               "action" => "fetch",
               "path" => "names",
               "result" => "ok",
               "warnings" => []
             }
           } = Jason.decode!(conn.resp_body)

    assert call(conn(:get, "/runs/#{id}/keys/signing")).resp_body != first
  end

  test "doesn't advance a run at its last step or an unknown run" do
    %{"id" => id} = start_run("valid-names")
    assert call(conn(:post, "/runs/#{id}/advance")).status == 409
    assert call(conn(:post, "/runs/unknown/advance")).status == 404
  end

  test "two runs of a case have their own steps" do
    %{"id" => first} = start_run("signing-key-replaced")
    %{"id" => second} = start_run("signing-key-replaced")
    assert call(conn(:post, "/runs/#{first}/advance")).status == 200

    assert call(conn(:get, "/runs/#{first}/keys/signing")).resp_body !=
             call(conn(:get, "/runs/#{second}/keys/signing")).resp_body
  end

  test "serves a registry file with a freshness header and an ETag" do
    %{"id" => id} = start_run("valid-names")
    conn = call(conn(:get, "/runs/#{id}/names"))
    assert conn.status == 200
    assert [_value] = get_resp_header(conn, "x-hex-freshness")
    assert [_etag] = get_resp_header(conn, "etag")
  end

  test "answers a matching ETag with 304 and a freshness header" do
    %{"id" => id} = start_run("valid-names")
    [etag] = call(conn(:get, "/runs/#{id}/names")) |> get_resp_header("etag")

    conn = conn(:get, "/runs/#{id}/names") |> put_req_header("if-none-match", etag) |> call()
    assert conn.status == 304
    assert conn.resp_body == ""
    assert [_value] = get_resp_header(conn, "x-hex-freshness")
  end

  test "serves the key lists without a freshness header" do
    %{"id" => id} = start_run("valid-names")

    for path <- ["keys/intermediate", "keys/signing"] do
      conn = call(conn(:get, "/runs/#{id}/#{path}"))
      assert conn.status == 200
      assert get_resp_header(conn, "x-hex-freshness") == []
    end
  end

  test "answers 404 for an unknown run or file" do
    %{"id" => id} = start_run("valid-names")
    assert call(conn(:get, "/runs/unknown/names")).status == 404
    assert call(conn(:get, "/runs/#{id}/other")).status == 404
  end
end
