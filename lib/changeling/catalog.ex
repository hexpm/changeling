defmodule Changeling.Catalog do
  @moduledoc """
  The packages and the policies of the `catalog` registry.

  The packages are made for the policy rules: `bellows` has advisories of
  each severity, `crucible` has a release for each retirement reason, and
  `drift` has releases of different ages. The time of a release is relative to
  the start of the server.

  Each release has a tarball with a small project for the build tool of its
  package: Mix, rebar3 or Gleam.
  """

  alias Changeling.Catalog.Source
  alias Changeling.{Messages, Tarball}
  alias Changeling.Proto.Package

  alias Changeling.Proto.Package.{
    Dependency,
    Override,
    PackageRef,
    Policy,
    Release,
    RepositoryPolicy,
    Restriction,
    RetirementStatus,
    SecurityAdvisory,
    Timestamp
  }

  @day 86_400

  @doc "The packages. `now` is the start of the server in Unix seconds."
  def packages(now), do: Enum.map(sources(now), &package/1)

  @doc "The tarballs of the releases, by their path in the repository."
  def tarballs(now) do
    for source <- sources(now), release <- source.releases, into: %{} do
      {"tarballs/#{source.name}-#{release.version}.tar", tarball(source, release).tarball}
    end
  end

  defp sources(now) do
    old = now - 400 * @day

    [
      source("anvil", "mix", [
        release("1.0.0", old),
        release("1.1.0", old),
        release("2.0.0", old)
      ]),
      source(
        "bellows",
        "rebar3",
        [
          release("1.0.0", old),
          release("1.1.0", old, advisory_indexes: [0]),
          release("1.2.0", old, advisory_indexes: [1]),
          release("1.3.0", old, advisory_indexes: [2]),
          release("1.4.0", old, advisory_indexes: [0, 1]),
          release("1.5.0", old, advisory_indexes: [3])
        ],
        advisories: [
          advisory("CHG-2026-0001", :SEVERITY_LOW, ["CVE-2026-10001"]),
          advisory("CHG-2026-0002", :SEVERITY_HIGH, ["CVE-2026-10002"]),
          advisory("CHG-2026-0003", :SEVERITY_CRITICAL, []),
          advisory("CHG-2026-0004", :SEVERITY_NONE, [])
        ]
      ),
      source(
        "crucible",
        "mix",
        [
          release("1.0.0", old),
          release("1.1.0", old, retired: retired(:RETIRED_SECURITY, "Leaks its secrets")),
          release("1.2.0", old, retired: retired(:RETIRED_DEPRECATED, "Use 2.0")),
          release("1.3.0", old, retired: retired(:RETIRED_INVALID, nil)),
          release("1.4.0", old, retired: retired(:RETIRED_RENAMED, "Renamed to kiln")),
          release("1.5.0", old, retired: retired(:RETIRED_OTHER, nil))
        ],
        app: "crucible_app"
      ),
      source(
        "drift",
        "gleam",
        [
          release("1.0.0", old),
          release("1.1.0", now - 10 * @day),
          release("1.2.0", now - 3 * @day),
          release("1.3.0", now - 3600, advisory_indexes: [0]),
          release("1.4.0", nil)
        ],
        advisories: [advisory("CHG-2026-0005", :SEVERITY_HIGH, [])]
      ),
      source("ember", "mix", [
        release("0.1.0", old, dependencies: [dependency("anvil", "~> 1.0")]),
        release("0.2.0", old,
          dependencies: [
            dependency("anvil", "~> 2.0"),
            dependency("bellows", "~> 1.0", optional: true),
            dependency("crucible", ">= 1.0.0", app: "crucible_app")
          ]
        )
      ])
    ]
  end

  @doc "The policies."
  def policies do
    [
      policy("advisory-high", "Blocks a release with an advisory of high severity or above.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_HIGH}
      ),
      policy("advisory-none", "Blocks a release with any advisory.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_NONE}
      ),
      policy("retirement-security", "Blocks a release retired as a security risk or as invalid.",
        restriction: %Restriction{retirement_reasons: [:RETIRED_SECURITY, :RETIRED_INVALID]}
      ),
      policy("cooldown-week", "Blocks a release that is less than 7 days old.",
        restriction: %Restriction{cooldown: "7d"}
      ),
      policy("cooldown-two-weeks", "Blocks a release that is less than 2 weeks old.",
        restriction: %Restriction{cooldown: "2w"}
      ),
      policy("cooldown-month", "Blocks a release that is less than 30 days old.",
        restriction: %Restriction{cooldown: "1mo"}
      ),
      policy("cooldown-zero", "Has a cooldown of 0, which is no minimum age.",
        restriction: %Restriction{cooldown: "0"}
      ),
      policy("override-allow", "Allows bellows in spite of its advisories.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_NONE},
        overrides: [override(:OVERRIDE_ACTION_ALLOW, "bellows")]
      ),
      policy("override-deny", "Denies the 1.x releases of anvil.",
        overrides: [override(:OVERRIDE_ACTION_DENY, "anvil", requirement: "~> 1.0")]
      ),
      policy("override-specific-allow", "Denies bellows, and allows its release 1.0.0.",
        overrides: [
          override(:OVERRIDE_ACTION_DENY, "bellows"),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", requirement: "== 1.0.0")
        ]
      ),
      policy("override-specific-deny", "Allows bellows, and denies its release 1.0.0.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_NONE},
        overrides: [
          override(:OVERRIDE_ACTION_ALLOW, "bellows"),
          override(:OVERRIDE_ACTION_DENY, "bellows", requirement: "== 1.0.0")
        ]
      ),
      policy("override-advisory", "Accepts one advisory of bellows, named by an alias.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_HIGH},
        overrides: [
          override(:OVERRIDE_ACTION_ADVISORY, "bellows", advisory_id: "cve-2026-10002")
        ]
      ),
      policy("override-retirement", "Accepts the security retirement of crucible.",
        restriction: %Restriction{retirement_reasons: [:RETIRED_SECURITY, :RETIRED_DEPRECATED]},
        overrides: [
          override(:OVERRIDE_ACTION_RETIREMENT, "crucible", retirement_reason: :RETIRED_SECURITY)
        ]
      ),
      policy(
        "override-cooldown",
        "Leaves drift out of the cooldown, and not out of anything else.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_HIGH, cooldown: "7d"},
        overrides: [override(:OVERRIDE_ACTION_COOLDOWN, "drift")]
      ),
      policy("override-invalid", "Has overrides for bellows that a client must ignore.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_HIGH},
        overrides: [
          override(:OVERRIDE_ACTION_ADVISORY, "bellows"),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", advisory_id: "CHG-2026-0002"),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", retirement_reason: :RETIRED_SECURITY),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", requirement: "not a requirement"),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", comment: String.duplicate("a", 501)),
          override(:OVERRIDE_ACTION_ALLOW, "bellows", comment: "a line\nand another"),
          override(:OVERRIDE_ACTION_ADVISORY, "bellows",
            advisory_id: "CHG-2026-0002",
            retirement_reason: :RETIRED_SECURITY
          ),
          override(9, "bellows")
        ]
      ),
      policy(
        "override-invalid-retirement",
        "Has RETIREMENT overrides for crucible that a client must ignore.",
        restriction: %Restriction{retirement_reasons: [:RETIRED_SECURITY]},
        overrides: [
          override(:OVERRIDE_ACTION_RETIREMENT, "crucible"),
          override(:OVERRIDE_ACTION_RETIREMENT, "crucible", retirement_reason: 9),
          override(:OVERRIDE_ACTION_RETIREMENT, "crucible",
            retirement_reason: :RETIRED_SECURITY,
            advisory_id: "CHG-2026-0002"
          )
        ]
      ),
      policy("advisory-and-cooldown", "Has a limit for advisories and a cooldown of 7 days.",
        restriction: %Restriction{advisory_min_severity: :SEVERITY_HIGH, cooldown: "7d"}
      ),
      policy("other-repository", "Denies anvil of the repository hexpm, which isn't this one.",
        repository: "hexpm",
        overrides: [override(:OVERRIDE_ACTION_DENY, "anvil")]
      )
    ]
  end

  defp source(name, build_tool, releases, options \\ []) do
    %{
      name: name,
      app: Keyword.get(options, :app, name),
      build_tool: build_tool,
      releases: releases,
      advisories: Keyword.get(options, :advisories, [])
    }
  end

  defp package(source) do
    %Package.Package{
      repository: Messages.repository(),
      name: source.name,
      advisories: source.advisories,
      releases:
        for release <- source.releases do
          tarball = tarball(source, release)

          %Release{
            release
            | inner_checksum: tarball.inner_checksum,
              outer_checksum: tarball.outer_checksum
          }
        end
    }
  end

  defp tarball(source, %Release{version: version, dependencies: dependencies}) do
    dependencies =
      for dependency <- dependencies do
        %{
          package: dependency.package,
          app: dependency.app || dependency.package,
          requirement: dependency.requirement,
          optional: dependency.optional || false
        }
      end

    files =
      Source.files(source.build_tool, source.app, version, Messages.repository(), dependencies)

    requirements =
      for dependency <- dependencies do
        {dependency.package,
         [
           {"app", dependency.app},
           {"optional", dependency.optional},
           {"requirement", dependency.requirement}
         ]}
      end

    Tarball.build(
      [
        {"name", source.name},
        {"version", version},
        {"app", source.app},
        {"description", "A package of the Changeling catalog"},
        {"licenses", ["Apache-2.0"]},
        {"build_tools", [source.build_tool]},
        {"files", files |> Enum.map(&elem(&1, 0)) |> Enum.sort()},
        {"requirements", requirements}
      ],
      files
    )
  end

  defp release(version, published_at, fields \\ []) do
    struct!(
      %Release{
        version: version,
        inner_checksum: <<>>,
        published_at: published_at && %Timestamp{seconds: published_at, nanos: 0}
      },
      fields
    )
  end

  defp advisory(id, severity, aliases) do
    %SecurityAdvisory{
      id: id,
      summary: "An example advisory of the Changeling catalog",
      html_url: "https://osv.dev/vulnerability/#{id}",
      api_url: "https://api.osv.dev/v1/vulns/#{id}",
      severity: severity,
      aliases: aliases
    }
  end

  defp retired(reason, message), do: %RetirementStatus{reason: reason, message: message}

  defp dependency(package, requirement, fields \\ []) do
    struct!(%Dependency{package: package, requirement: requirement}, fields)
  end

  defp policy(name, description, fields) do
    %Policy{
      repository: Messages.repository(),
      name: name,
      description: description,
      visibility: :VISIBILITY_PUBLIC,
      repositories: [
        %RepositoryPolicy{
          repository: Keyword.get(fields, :repository, Messages.repository()),
          restriction: fields[:restriction],
          overrides: Keyword.get(fields, :overrides, [])
        }
      ]
    }
  end

  defp override(action, package, fields \\ []) do
    {requirement, fields} = Keyword.pop(fields, :requirement)
    ref = %PackageRef{package: package, requirement: requirement}
    struct!(%Override{action: action, ref: ref}, fields)
  end
end
