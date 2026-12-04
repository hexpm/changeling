# Changeling

A server of test registries for Hex clients, with conformance cases for them. A changeling is an impostor that takes the place of the real one, and most registries of this server are that. It follows the [registry signing keys](https://github.com/hexpm/specifications/pull/97) specification.

The server has two kinds of things:

- A **registry** is a repository that the server serves. Some registries are correct. Most have one defect, such as a signature by a revoked key or an expired freshness header. Use a registry by itself to try a client by hand.
- A **case** names a registry, the configuration of a client, and the result that the client must get. A test suite runs the cases.

The server signs with keys that it generates when it starts, and every expiry is relative to the current time. Nothing in a case depends on a fixed date.

## Running the server

```sh
mix deps.get
mix run --no-halt
```

The server listens on port 4000. Set `PORT` for another port.

Each push to `main` publishes a Docker image with the commit SHA as the tag:

```sh
docker run --rm -p 4000:4000 ghcr.io/hexpm/changeling:COMMIT_SHA
```

Start a new server for each test run. The server builds the registries one time at its start, and every time in them is relative to that start. A server that runs for more than 3 days gives wrong results for the cooldown cases, because the releases of `catalog` are then older than a case expects. After 30 days every signing key list is expired.

## The registries

`GET /registries` returns the registries as JSON:

```json
{
  "repository": "changeling",
  "registries": [
    {
      "name": "freshness-expired",
      "description": "The entry of the freshness header expired one hour before the response.",
      "url": "http://localhost:4000/registries/freshness-expired",
      "root_keys": ["-----BEGIN PUBLIC KEY-----\n..."],
      "root_threshold": 2,
      "states": 1
    }
  ]
}
```

Configure a repository in a client with the name in `repository`, the `url`, the `root_keys` and the `root_threshold`.

Two registries have no defect and are for use by hand:

- `valid` has the packages ecto and phoenix and the policy prod, with little in them.
- `catalog` has the packages anvil, bellows, crucible, drift and ember, with dependencies, advisories, retired releases and releases of different ages. It also has one policy for each policy rule, such as `advisory-high` and `cooldown-week`. The policy cases use it.

`catalog` has a tarball for each release at `tarballs/NAME-VERSION.tar`, with a small project for Mix (anvil, crucible, ember), rebar3 (bellows) or Gleam (drift). The checksums in the package files are the ones of the tarballs. No other registry has tarballs.

A registry with more than one state changes between the commands of a client, for example to a newer key list. The `url` serves the first state. To go through the states, start a run with the name of the registry, as described under [Running a case](#running-a-case): `POST /runs?registry=signing-key-replaced`.

## The cases

`GET /cases` returns the cases as JSON:

```json
{
  "repository": "changeling",
  "cases": [
    {
      "name": "signing-list-rollback",
      "description": "The client rejects the older signing key list with a warning, ...",
      "type": "verification",
      "registry": "signing-list-rollback",
      "requires": [],
      "root_keys": ["-----BEGIN PUBLIC KEY-----\n..."],
      "root_threshold": 2,
      "min_version": 0,
      "steps": [
        {"action": "fetch", "path": "names", "result": "ok", "error": null, "warnings": [], "wait_seconds": 0},
        {
          "action": "fetch",
          "path": "names",
          "result": "error",
          "error": "untrusted_signature",
          "warnings": ["key_list_rollback"],
          "wait_seconds": 0
        }
      ]
    }
  ]
}
```

| Field | Meaning |
|---|---|
| `repository` | The repository name in every registry file. Configure the client's repository with this name. |
| `name` | The name of the case. Its first part says what the case is about, see [Names](#names). |
| `description` | What the client does, and why. The description of the registry says what the repository serves. A case without a text of its own has the description of its registry. |
| `type` | What the case tests. `verification` is the verification of key lists, signatures and freshness headers. `payload` is the check of a payload against the repository and the name that the client requested. `policy` is the evaluation of a dependency policy, see [Policy cases](#policy-cases). |
| `registry` | The name of the registry of the case. |
| `requires` | The features that a client needs for the case. A client without one of them skips the case. The features are `freshness` for the freshness header, `policies` for dependency policies, `advisories` for the security advisories of a package and `cache` for cached registry entries that the client uses after a fetch that failed. |
| `root_keys` | The root public keys of the client's repository, as PEM. They are ECDSA P-384 keys. A case can name one key twice. |
| `root_threshold` | The number of root keys that have to sign the intermediate key list. |
| `min_version` | The lowest version of the intermediate key list that the client accepts. |
| `steps` | One step for each state of the registry. |
| `action` | What the client does in the step. `fetch` is in the cases of the types `verification` and `payload`, and `evaluate` is in the cases of the type `policy`. |
| `path` | The path of the registry file that the client fetches in this step. |
| `result` | `ok` if the client accepts the file, `error` if the command fails. |
| `error` | The name of the error from the specification, or `null`. `bad_repo_name` isn't from the specification. It is the hex_core error for a payload whose `repository` or `name` isn't the one that the client requested. |
| `warnings` | The names of the errors and warnings that the client reports and continues after. |
| `wait_seconds` | The number of seconds that the client waits before the step. |

### Policy cases

A step of a case with the type `policy` has the action `evaluate` and other fields:

```json
{
  "action": "evaluate",
  "policy": "advisory-high",
  "package": "bellows",
  "decisions": [
    {"version": "1.0.0", "decision": "allowed", "reasons": []},
    {"version": "1.2.0", "decision": "blocked", "reasons": ["advisory"]}
  ]
}
```

The client fetches `policies/POLICY` and `packages/PACKAGE` from the repository of the run and verifies them. It then evaluates the policy for each release in `decisions`, for the repository of the run and at the current time, and compares the decision. A reason is `advisory`, `retirement`, `cooldown` or `override_deny`, and the order of the reasons has no meaning.

The policy cases cover the rules of the "Dependency policies" section of `registry-v2.md`. They leave out what that section doesn't define: an advisory without a severity, a cooldown that the client can't parse, two final overrides of the same specificity, and pre-release versions.

### Names

The first part of a name says what the registry or the case is about:

| Names that start with | Are about |
|---|---|
| `valid-` | Files that a client accepts |
| `file-` | A registry file and its signatures |
| `signing-list-`, `signing-key-` | The signing key list, `keys/signing` |
| `intermediate-list-`, `intermediate-key-` | The intermediate key list, `keys/intermediate`, and the root keys that sign it |
| `root-key-`, `root-keys-` | A change of the status of root keys between two states |
| `freshness-` | The freshness header |
| `cache-` | The use of a cached entry after a fetch that failed |
| `payload-` | The repository and the name in a payload |
| `policy-` | The evaluation of a dependency policy |

A registry has the name of its case if only that case uses it. A registry that several cases use has a name for what it serves, such as `valid`, `payload-other-repository` and `names-and-versions-swapped`.

## Running a case

A run is one pass of a client through the states of a registry. A case has one step for each state. The repository of a run has one URL for all states, so the configuration of the client doesn't change during the run.

1. Start a run:

   ```sh
   curl -X POST 'http://localhost:4000/runs?case=signing-list-rollback'
   ```

   ```json
   {
     "id": "3f9c2a7d51b0e648",
     "repository": "changeling",
     "repository_url": "http://localhost:4000/runs/3f9c2a7d51b0e648",
     "advance_url": "http://localhost:4000/runs/3f9c2a7d51b0e648/advance",
     "state": 1,
     "registry": "signing-list-rollback",
     "case": {"name": "signing-list-rollback", "...": "..."}
   }
   ```

   `state` is the number of the state that the repository serves. `case` is the same object as in `/cases`. A run of a registry without a case has no `case`. The server reads no request body.

2. Configure a repository with `repository`, `repository_url`, and the `root_keys`, `root_threshold` and `min_version` of the case. The client has no stored key lists and no cached registry entries.
3. Wait for `wait_seconds` of the first step. Fetch and verify the file at `path` of that step in a new command. Compare the result with `result`, `error` and `warnings`.
4. For each further step, send `POST` to `advance_url`. The repository then serves the next state at the same URL. The response is `{"state": 2, "step": {...}}`, with the step of the case for that state. A run without a case has no `step`. Run the client again, with the stored key lists from the step before.

A new command means that the client hasn't run a key list update in this command.

`POST` to `advance_url` at the last state returns the status `409`.

A case with more than one step tests the stored key lists. Its first step gives the client valid lists. In a later step with an error, a key that the stored signing key list doesn't have signed the files. The client then updates its key lists, rejects the new lists with a warning, continues with the stored lists and rejects the file.

A client that has no names for its errors can compare `result` only.

The server keeps its runs in memory until it stops. Runs don't affect each other, so a test suite can run cases in parallel.

## What a repository serves

Every registry has these paths under its URL:

- `keys/intermediate` and `keys/signing`
- `names` and `versions`

Every registry except `catalog` also has `packages/ecto` and `policies/prod`. `catalog` has `packages/NAME` for anvil, bellows, crucible, drift and ember, `tarballs/NAME-VERSION.tar` for each release, and `policies/NAME` for each of its policies. `GET /registries/catalog/names` and the policy cases in `/cases` give the names.

A registry response has an `ETag`. A request with exactly that value in `If-None-Match` gets a `304` response. Registry responses with the status `200` and `304` have the `x-hex-freshness` header, which the server signs for each response.

Only `catalog` has package tarballs. A tarball response has an `ETag` and no freshness header.

## What the cases don't cover

- A client that learns of a revoked key from a scheduled key list update. The update is at most every 24 hours.
- The freshness check on a `304` response, apart from the header being there.
- The exact limits of an expiry, such as a key list that expires in exactly 60 days.
- Stored key lists that stop being usable because the client's root keys or root threshold change. The configuration is the same for every step of a case.

## Development

```sh
mix test
```

The tests run every case with [hex_core](https://github.com/hexpm/hex_core), which is a dependency of the tests only. hex_core has no policy evaluation, so the tests only check that a policy case names a policy and releases that its registry serves. A case that hex_core fails is in `@hex_core_gaps` in `test/changeling/cases_test.exs`, with the reason.

The server doesn't depend on a Hex client. It encodes with the `protobuf` package and signs with `public_key`, so a client that runs the cases doesn't test its own code against itself.

### The message modules

The modules in `lib/changeling/proto` are generated from the schemas in the `registry` directory of [hexpm/specifications](https://github.com/hexpm/specifications). Generate them again when a schema changes. This needs `protoc`:

```sh
scripts/generate_proto.sh ../specifications
```

### Adding a registry and a case

Each registry is one module in `lib/changeling/registries`:

```elixir
defmodule Changeling.Registries.SigningListExpiryTooFar do
  @moduledoc """
  The signing key list expires 120 days after the server started.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository(signing: signing_key_list(expires_at: now() + days(120)))]
  end
end
```

- The module name gives the name of the registry, `signing-list-expiry-too-far`.
- The `@moduledoc` is the description in `/registries`. It says what the repository serves, and nothing about a client.
- `states/0` returns one repository for each state. `repository/1` is a repository that a client accepts, and the registry replaces the part that it changes. `Changeling.Fixtures` has the functions that build the parts.
- `use Changeling.Registry` takes `root_keys:` and `root_threshold:`, which say how a client is configured for the registry.

Each case is one module in `lib/changeling/cases`:

```elixir
defmodule Changeling.Cases.SigningListExpiryTooFar do
  @moduledoc """
  The limit is 60 days after the client's current time.
  """

  use Changeling.Case,
    type: :verification,
    registry: Changeling.Registries.SigningListExpiryTooFar

  @impl true
  def steps do
    [step(result: :key_list_expiry_too_far)]
  end
end
```

- The `@moduledoc` is the description in `/cases`. It says what the client does and why. A case can leave it out when the description of the registry says enough, and then has that description.
- `steps/0` returns one step for each state of the registry, with the file to fetch and the expected result.
- `use Changeling.Case` takes `type:` and `registry:`. It also takes `root_keys:` and `root_threshold:` for a client that isn't configured like the registry says, `min_version:` and `requires:`.
- Several cases can name one registry. The cases for a valid file all name `Changeling.Registries.Valid`. Give a registry that only one case uses the name of that case.

A registry module is a `Plug.Router`. It can have a route for a response that a repository can't describe, such as an error status. A request that no route matches gets the file of the repository:

```elixir
defmodule Changeling.Registries.SigningListServerError do
  @moduledoc """
  The repository answers a request for keys/signing with the status 500.
  """

  use Changeling.Registry

  @impl true
  def states do
    [repository()]
  end

  get "/keys/signing" do
    send_resp(conn, 500, "")
  end
end
```

`state(conn)` gives a route the number of the state that the request is for.

The server finds the modules by itself. The router mounts a registry module at `/registries/NAME` and at the URL of each run.
