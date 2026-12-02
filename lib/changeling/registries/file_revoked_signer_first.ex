defmodule Changeling.Registries.FileRevokedSignerFirst do
  @moduledoc """
  Each registry file has two signature entries. The first is by a signing key
  that the signing key list marks KEY_REVOKED, and the second is by the active
  one.
  """

  use Changeling.Registry

  @impl true
  def states do
    signing = signing_key_list(keys: [key("signing-2", status: :revoked), key("signing-1")])
    files = registry_files(["signing-2", "signing-1"])
    [repository(signing: signing, files: files)]
  end
end
