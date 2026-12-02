defmodule Changeling.Registries.FileInvalidEntriesFirst do
  @moduledoc """
  The names file has five signature entries. The first four aren't valid: one
  by a key that the signing key list doesn't name, one with a signature that
  isn't DER, one with the key_id of another key, and one with the prefix of
  the versions resource. The fifth is valid.
  """

  use Changeling.Registry

  @impl true
  def states do
    valid = signature("signing-1", :names, payload(:names))

    signatures = [
      signature("signing-unlisted", :names, payload(:names)),
      %Signature{key_id: key_id("signing-1"), signature: "not a signature"},
      %{valid | key_id: key_id("signing-unlisted")},
      signature("signing-1", :versions, payload(:names)),
      valid
    ]

    [with_names(names_file(signatures))]
  end
end
