defmodule Changeling.Repository do
  @moduledoc """
  What the server serves for one state of a registry.

    * `intermediate` and `signing` are the bodies of `keys/intermediate` and
      `keys/signing`, or nil for a `404` response.
    * `files` maps the path of a registry file to its body.
    * `tarballs` maps the path of a package tarball to its body.
    * `freshness` makes the value of the `x-hex-freshness` header of a registry
      response. It takes the SHA-256 of the `Signed.payload` of the file and
      the current time, and returns the value, or nil for a response without
      the header. The server calls it for each response, so a header is valid
      for 24 hours from the response.
  """

  import Plug.Conn

  alias Changeling.Proto.Signed.Signed

  @type t() :: %__MODULE__{
          intermediate: binary() | nil,
          signing: binary() | nil,
          files: %{String.t() => binary()},
          tarballs: %{String.t() => binary()},
          freshness: (binary(), integer() -> String.t() | nil)
        }

  @enforce_keys [:intermediate, :signing, :files, :freshness]
  defstruct [:intermediate, :signing, :files, :freshness, tarballs: %{}]

  @doc "Sends the file at `path` of the repository, or a `404` response."
  def serve(conn, %__MODULE__{} = repository, path) do
    case file(repository, path) do
      {:ok, body, kind} ->
        conn
        |> put_resp_header("content-type", "application/octet-stream")
        |> put_freshness(repository, body, kind)
        |> send_body_or_not_modified(body)

      :error ->
        send_resp(conn, 404, "not found\n")
    end
  end

  defp file(%__MODULE__{intermediate: body}, "keys/intermediate"), do: found(body, :key_list)
  defp file(%__MODULE__{signing: body}, "keys/signing"), do: found(body, :key_list)

  defp file(%__MODULE__{tarballs: tarballs}, "tarballs/" <> _name = path) do
    found(Map.get(tarballs, path), :tarball)
  end

  defp file(%__MODULE__{files: files}, path), do: found(Map.get(files, path), :registry_file)

  defp found(nil, _kind), do: :error
  defp found(body, kind), do: {:ok, body, kind}

  defp put_freshness(conn, _repository, _body, kind) when kind in [:key_list, :tarball], do: conn

  defp put_freshness(conn, %__MODULE__{freshness: freshness}, body, :registry_file) do
    case freshness.(payload_hash(body), System.os_time(:second)) do
      nil -> conn
      value -> put_resp_header(conn, "x-hex-freshness", value)
    end
  end

  # A body that isn't a gzipped Signed message has no payload. The header is
  # then for the body, and the client rejects the file before it reads the
  # header.
  defp payload_hash(body) do
    payload =
      try do
        %Signed{payload: payload} = Signed.decode(:zlib.gunzip(body))
        payload
      rescue
        _error -> body
      end

    :crypto.hash(:sha256, payload)
  end

  defp send_body_or_not_modified(conn, body) do
    etag = ~s("#{Base.encode16(:crypto.hash(:sha256, body), case: :lower)}")
    conn = put_resp_header(conn, "etag", etag)

    if etag in get_req_header(conn, "if-none-match") do
      send_resp(conn, 304, "")
    else
      send_resp(conn, 200, body)
    end
  end
end
