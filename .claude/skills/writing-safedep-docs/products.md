# SafeDep Product Map (stable facts only)

> **Purpose:** Per-product card with only the facts that almost never change — name, one-line purpose, public repo (where applicable), docs home, key concepts. Anything mutable (CLI flags, feature lists, supported package managers, version-specific behavior) is **not** here — read the product's `README.md` / `AGENTS.md` on demand.
>
> **If a fact below contradicts the product's current README, the README wins.** Open a PR against this file.

---

## vet

- **One-liner:** A scanner for repositories, packages and container images that finds attacks (such as malicious packages), vulnerabilities, license issues and risky workflows, and gates a pull request on a policy.
- **What it is:** A CLI (`vet scan`, `vet endpoint audit`, `vet report`, `vet policy`, `vet ci`, `vet auth`, `vet doctor`) and a GitHub Action in the same repo (`uses: safedep/vet@<commit SHA>`). Policy rules are CEL in a `when:` key of a YAML policy file.
- **Public repo:** `github.com/safedep/vet`. The docs describe the `v2` branch (the default branch) with no version number. vet v1 and `safedep/vet-action` are retired from the docs (2026-12-17).
- **Docs home:** **Visibility & Governance › Repository Scanning** (`governance/vet/overview` is the landing page). Fleet deployment is `governance/vet/mdm/overview`. Blocking in pull requests is `package-security/vet/github-actions`. The policy reference is `reference/vet-policy`. Package sightings in SafeDep Cloud are `governance/cloud/endpoint-hub/installed-packages`. The standalone **xBom** product is a separate repo (`github.com/safedep/xbom`), not part of vet.
- **Key concepts surfaced:** CEL (policy rules), Malysis (intelligence backend), Policy, SBOM (CycloneDX 1.7).
- **Where to read up-to-date facts:** `git -C ../vet show origin/v2:docs/README.md` and the pages it lists: `docs/cmd/` (every command), `docs/policy.md`, `docs/controls.md`, `docs/output.md`, `docs/github-action.md`, `docs/ci.md`, `docs/inventory.md`, `docs/install.md`, and `docs/release-notes/v2.0.0.md` (the v1 to v2 map). The `main` branch is v1: do not read facts from it.
- **Install:** import `snippets/install-vet.mdx`, never copy the commands. While vet is in pre-release, the snippet holds the pre-release channels. A stable release changes that one file.

---

## pmg (Package Manager Guard)

- **One-liner (from README):** Block malicious npm and pip packages before they install. Defense in depth for the package managers you already use.
- **What it is:** A wrapper / proxy around `npm` and `pip` (and similar) that intercepts installs and blocks known-malicious packages at the dev machine, before code touches disk.
- **Public repo:** `github.com/safedep/pmg`
- **Docs home:** **Package Security › Block at Install** (`package-security/pmg/`). R8 landing at `package-security/pmg/overview`. Fleet MDM how-tos live under **Package Security › Deploy to a Fleet** (`package-security/pmg/mdm/`).
- **Key concepts surfaced:** Malysis (intelligence used to decide block/allow), Package Manager interception, Truststore.
- **Where to read up-to-date facts:** `README.md`, `CLAUDE.md`, `AGENTS.md` in the pmg repo; `cmd/` for command surface; `packagemanager/` and `extractor/` for what's supported.
- **Note:** `pmg` and the vet GitHub Action together are the two halves of Package Security: local machine and CI/CD. Both block malicious packages; they differ only in *where*.

---

## gryph

- **One-liner (from repo description):** Security layer for AI coding agents. Works with Claude Code, Cursor, Windsurf, Gemini CLI, OpenCode, Pi Agent and more.
- **What it is:** An **audit and policy** layer for AI coding agents. It *records* what an agent reads, writes, and runs into a **local** audit log. Since v0.8.0, a YAML policy can `block`, `warn`, `guidance` (the YAML value, not `guide`), `escalate`, `defer` or `allow` each action. The policy is **off by default** (`gryph config set policy.enabled true`). Gryph is **not** a sandbox: it does not isolate the agent process (that is PMG, see `ai-security/sandbox-coding-agents`). Commands: `gryph logs` (recent activity), `gryph query` (filter the log), `gryph sessions` and `gryph session <id>` (list and show sessions), `gryph policy init|edit|validate|test`. There is no `replay` command: describe `gryph session <id> --show-diff` instead.
- **Public repo:** `github.com/safedep/gryph`
- **Docs home:** **AI Agent Security**. R8 landing page is live at `ai-security/gryph-overview`.
- **Key concepts surfaced:** AI agent observability, local audit trail, agent action policy. Different from MCP (Gryph *observes and can block* the agent at runtime; MCP exposes SafeDep tools *to* the agent).
- **Where to read up-to-date facts:** `README.md`, `CLAUDE.md`, `AGENTS.md` in the gryph repo; `cli/` and `cmd/` for surface; `agent/` for supported agents.

---

## SafeDep MCP server

- **One-liner:** A Model Context Protocol (MCP) server that exposes SafeDep's package-intelligence and vet capabilities to AI coding tools (Claude Code, Cursor, etc.) so the agent can ask "is this package safe?" before suggesting `npm install`.
- **What it is:** Not a separate repo — lives inside the vet repo at `mcp/`.
- **Docs home:** **AI Agent Security** (`ai-security/mcp-server`). Hosted endpoint: `mcp.safedep.io`. The `safedep` CLI configures it via `safedep setup mcp install`.
- **Where to read up-to-date facts:** `mcp/` in the vet repo; `safedep-cli` for the `setup mcp` flow.
- **Distinction:** MCP = give SafeDep *to* the AI tool (the agent can ask "is this package safe?"). Gryph = *observe and record* what the AI tool does, and optionally block an action with a policy. Different products, both under AI Agent Security, never conflate them.

---

## xBom

- **One-liner (repo tagline):** Generate xBOMs enriched with AI, SaaS, Crypto and more using static code analysis. **Caveat:** the latest release (v0.0.3) has signatures for AI SDKs, some cloud services and cryptography. It covers Python and Java, with partial JavaScript. Go signatures are only on `main`. vet has more signatures, so the docs recommend vet for an SBOM or an AI BOM. Verify the current coverage against the xbom release tag before writing.
- **What it is:** A standalone CLI that generates a Bill of Materials (CycloneDX) from static code analysis, covering the AI SDKs, cloud services and cryptography that code analysis finds, not declared packages. It is separate from vet's own SBOM output (`governance/vet/dependency-inventory`). Do not conflate the two.
- **Public repo:** `github.com/safedep/xbom`. Installs via `brew install safedep/tap/xbom` or a pre-built binary; **no npm package**.
- **Docs home:** **Visibility & Governance › Bill of Materials** (`governance/xbom/`).
- **Key concepts surfaced:** SBOM / xBOM, CycloneDX, dependency inventory.
- **Where to read up-to-date facts:** `README.md` in the xbom repo.

---

## SafeDep Cloud / Endpoint Hub

- **One-liner:** SafeDep Cloud is the hosted control and management plane — policy, multi-repo / multi-machine visibility, org governance.
- **What it is:** A closed-source hosted offering. It surfaces in the docs as user-facing features: **SafeDep Cloud, Endpoint Hub, Endpoint Sync, Malware Analysis, Cloud Policy, Tenants & Access.**
- **Public repos:** none — the implementation is internal. Document the user-facing surface only (UI flows, API endpoints exposed to users, concepts).
- **Docs home:** **Visibility & Governance**, across the SafeDep Cloud (with Endpoint Hub nested), Cloud Policy, and Access & Identity groups. R2 reminder: Cloud features get a simple `<Note>` callout, **not** a separate persona/tier tab.
- **Plans:** Free, Team, and Enterprise. Never write "Pro" or "Professional": the API enum is `BILLING_TIER_PROFESSIONAL`, but the product, the pricing page, and `safedep subscription status` say Team. The pricing page (`https://safedep.io/pricing`) is the only source of plan data. Do not copy the plan table into the docs. A Cloud feature gets a `<Note>` that names the plan and links to the pricing page. Every PMG and Vet feature is open source, so a Cloud section says what Cloud adds (team-wide visibility, query, alerts), never that the tool feature itself is paid. SIEM integrations and MDM fleet sync are Enterprise. Feature gates live in Control Tower `models/billing_tier.go`.
- **SQL gotcha:** Control Tower sets `endpoints.endpoint_type` from the PMG session summary (`1` developer machine, `2` CI runner, `4` Kubernetes workload). An endpoint shows `0` until a summary with an invocation context arrives. Enum columns come back as numbers in table and JSON output. PMG sets `package_guard_events.ci_provider` only for GitHub Actions (`internal/audit/cloud_env_resolver.go` has one resolver). Filter GitHub Actions events on `ci_provider = 'ENDPOINT_CI_PROVIDER_GITHUB_ACTIONS'`. For other CI systems, filter on an `endpoints.identifier` prefix set with `PMG_CLOUD_ENDPOINT_ID`. The query engine rejects `COUNT(*)`; use `COUNT(column)` or `COUNT(DISTINCT column)`.
- **Where to read up-to-date facts:** the live product (`app.safedep.io`), the public API reference under `api-reference/` in this docs repo, and any user-facing release notes. Do not document internal services, internal repo names, or non-public endpoints.
- **Public API surface — `buf.build/safedep/api`:** the canonical, public definition of everything you can do with/to SafeDep Cloud. Use it as the source of truth for API capabilities, request/response schemas, and service names:
  - API docs: `https://buf.build/safedep/api/docs` (e.g. `main:safedep.services.insights.v2`)
  - Generated SDKs (all supported languages): `https://buf.build/safedep/api/sdks`
  - When writing API/automation pages, link schemas to buf.build rather than restating them (R6) — the existing pattern is `vet/guides/insights-api-using-typescript.mdx`.
- **What lives in the user docs vs the product:** the docs site covers concepts, how-tos, and screens-level workflows. Exhaustive API/SDK reference belongs in the product's own reference (R6).

---

## Cloud Policy

- **One-liner:** One policy for each tenant in SafeDep Cloud. An Admin changes it with the safedep CLI, and PMG and the pull request checks apply it with no MDM push.
- **What it is:** Policy settings in layers (the SafeDep default policy, the policy base, then policy overrides that select endpoints and projects by label) plus package rules (block entries and trust entries). Each publish makes an immutable, numbered policy revision. A rollback is a new change, so revision numbers only go up.
- **Managed with:** the `safedep` CLI: `safedep policy` (`show`, `get`, `edit`, `change`, `revision`, `rule`, `decision list`), `safedep project|endpoint label set`, `safedep project|endpoint policy show`, `safedep audit event list`. Also the SafeDep Cloud console (app.safedep.io): **Settings › Cloud Policy** has **Policy** (tabs Overview, Configuration, Package Rules, Changes, Revisions), **Endpoints & Projects** (labels, bulk Set/Remove Label, resolved policy) and **Decisions**; **Block Package** is on each Cloud Policy page; the **Audit Log** page (Tenant group) is for Owners only. The console cannot restore the package rules of an old revision (CLI `--package-rules revision`) or create rules from a file (`-f`).
- **Enforced by:** PMG with `cloud.policy: true` (package rules, `package_admission.cooldown.min_age`) and the pull request check of the GitHub App and the Bitbucket app (`scan_gate.*`, package rules). Vet does not read it yet.
- **Plan:** Team or Enterprise (`FEATURE_POLICY_MANAGEMENT` in Control Tower `models/billing_tier.go`).
- **Docs home:** **Visibility & Governance › Cloud Policy** (`governance/cloud/policy/`, landing `governance/cloud/policy/overview`). Concepts in **Core Concepts › Policy** (`concepts/policy`, `policy-resolution`, `labels`, `package-rules`, `policy-revisions`). PMG setup at `package-security/pmg/cloud-policy`. Lookup at `reference/cloud-policy-settings` and `reference/cloud-policy-limits`. `governance/cloud/package-exclusions` is deprecated: trust entries with the scope `malware` replace Malicious Package Exclusions.
- **Vocabulary:** use the terms of Control Tower `docs/glossary.md`: policy, policy settings, policy base, policy override (never "override" alone), package rule, trust entry, block entry, trust scope, label, subject, policy revision (never "version"), policy change (never "draft" alone), resolved policy, default policy, tool managed file. Do not call package rules allowlist, denylist, waiver or exception. Do not confuse the cloud policy with policy as code (Vet filter suites) or with the deprecated Vet v1 `PolicyService`.
- **Where to read up-to-date facts:** Control Tower `services/tenantpolicy/` (`limits.go`, `validate.go`, `defaultpolicy/`, `direction.go`) and `services/integrations/scm/scanners/oss/policygate/`; the contract in `api/proto/safedep/policy/` and `api/proto/safedep/services/controltower/policy/v1/` (read `origin/main`); the CLI pages `docs/cmd/policy-*.md` in `safedep/cli`; PMG `internal/cloudpolicy/` and `docs/config.md#cloud-policy`; `dry/policy/match` for rule matching.

---

## Threat Intel Feed

- **One-liner:** A subscription feed of malicious open-source packages, delivered as an incremental API stream of reports and campaigns.
- **What it is:** The productized, user-facing surface of SafeDep's malware intelligence (Malysis). A ConnectRPC service, `safedep.services.threatintel.v1.ThreatIntelService`, on the data plane (`api.safedep.io`). Gated on the `FEATURE_THREAT_INTEL_FEED` entitlement (a paid add-on, `BILLING_ADD_ON_THREAT_INTEL_FEED`); no free/anonymous tier. This is the *product*, not the pipeline (R4): the Malysis pipeline underneath still never gets a tab.
- **Docs home:** **Threat Intel** tab (`threat-intel/`), landing at `threat-intel/overview`. Placed after Visibility & Governance.
- **Documented RPCs:** `ListPackageReports`, `GetPackageReport`, `ListCampaigns`, `GetCampaign`, `GetCampaignPackageReports`. **Implemented in the deployed service but intentionally NOT documented (not GA/polished as of 2026-08-20):** `ListSnapshots`, `GetSnapshotDownloadUrl` — do not add snapshot docs back without a GA signal from the team. **Not available at all** (return `unimplemented`): `ListIndicators`, `LookupIndicator`. The live/unimplemented split is set in `control-tower/microservices/threatintel/handler.go` (the deployed contract); handler wiring is the source of truth for what a customer can call, not the `api/` repo's local `threat_intel.proto`.
- **Key facts (verified 2026-08-20):** page caps 100 (reports, campaigns); reports cursor `(updated_at, report_id)`, campaigns `(last_activity_at, external_id)`; only **active** campaigns are served (`ScopeAvailableCampaigns`); ecosystem/verdict filters **fail closed** on an unusable value; ecosystem filter accepts any `Ecosystem` enum value except `UNSPECIFIED` (18 values on `main`, including `GITLAB_REPOSITORY` = 17 and `BITBUCKET_REPOSITORY` = 18). `ThreatActor` = `actorId` + `name` + `aliases`; `Campaign` has its own `iocs` (field 13) and `iocCount` is the size of that field, not a member aggregate. Headers: `Authorization` (key as-is, no `Bearer`) + `X-Tenant-ID`.
- **Stale-checkout trap (cost 2 doc errors here):** the sibling `api/` checkout was on a feature branch **27 commits behind `origin/main`**, so its threatintel protos were old. It made me wrongly delete `ECOSYSTEM_GITLAB_REPOSITORY`/`BITBUCKET_REPOSITORY` and `ThreatActor.actor_id` (both present on `main`), and initially muddied `GetCampaignPackageReports` (which `main` and the deployed handler both have). **Always `git fetch` and diff against `origin/main`** (or read the generated code control-tower builds against) before asserting a proto field exists or not. Do not trust the local working tree.
- **Where to read up-to-date facts:** protos at `api/proto/safedep/services/threatintel/v1/` and `api/proto/safedep/messages/threatintel/v1/`; implementation and the deployed RPC set at `control-tower/microservices/threatintel/` (`handler.go`, `services/`). Because the buf module may not be visible to every account, the docs restate the full contract in `threat-intel/schema` (a deliberate deviation from the usual "link to buf.build, don't restate" rule).

---

## Malysis (the intelligence layer — never a product tab)

- **One-liner:** SafeDep's threat intelligence layer — the malware detection / signal pipeline that powers vet, pmg, MCP, etc.
- **Status:** internal infrastructure; not directly user-facing.
- **Docs home: NONE as a tab or group.** R4 is explicit: the Malysis *pipeline* is the intelligence *underneath* the products; it is never a product tab. It appears as:
  - The user-facing detection story in the concept page `concepts/malicious-package` (the names "Malysis" and "Malbase" are internal and stay out of user docs). Note: "malicious package *protection*" is a solution (the Package Security tab), not a concept; the concept page is `concepts/malicious-package` (the malicious package itself) alongside `concepts/vulnerability`.
  - The signal source mentioned in product overviews (e.g. "pmg checks packages against SafeDep's malicious-package intelligence").
- **Why this matters:** treating the Malysis pipeline as a product tab is the textbook R3/R4 violation. If you find yourself writing "Malysis › setup" or "Malysis › API," stop — that content belongs under the specific product that uses it.
- **Shipped exception — the Threat Intel tab:** the user-facing TI *product* shipped as the **Threat Intel** tab (`threat-intel/`; see the Threat Intel Feed card above and `docs-ia.md` §8). The R4 distinction holds — the Malysis pipeline never gets a tab; the productized feed does. "Malysis" and "Malbase" stay out of user docs even in the Threat Intel tab.

---

## Reading order when starting work on a product

When asked to write or revise docs for a product, read in this order:

1. **This `products.md` card** — find the tab and stable facts.
2. **The product's `README.md`** (in its public repo) — current capabilities, supported package managers, etc.
3. **The product's `CLAUDE.md` / `AGENTS.md`** (if present) — internal conventions.
4. **The relevant section of `docs-ia.md` §7** — what pages already exist in this product's group.
5. **The existing pages** at those paths — match voice and depth.

Never write product behavior from memory. Package managers supported, CLI flags, default config locations, and version-specific behavior all drift between product releases.

---

## Verified facts & gotchas

> These are the traps a docs-correctness review surfaced. They can drift, so re-confirm against source when in doubt, but these were the known-correct values as of the IA migration. Each one was a real bug in the docs before it was fixed.

**Where the source lives** (sibling checkouts under `../`, next to this docs repo): `vet`, `pmg`, `safedep-cli`, `control-tower`, `xbom`, `homebrew-tap`. The vet GitHub Action is `action.yml` on the `v2` branch of the vet repo.

**Hosts (verified):**
- `app.safedep.io`: web console. API keys at `app.safedep.io/settings/api-keys`.
- `api.safedep.io`: data plane (API key auth).
- `cloud.safedep.io`: control plane (JWT / OAuth).
- `auth.safedep.io`: identity (OAuth2 / OIDC).
- `community-api.safedep.io`: keyless community API (pmg uses this).
- `mcp.safedep.io`: hosted MCP server.
- GONE: `platform.safedep.io` (retired, never present it as live). Does not exist: `community.safedep.io`.

**vet CLI traps (verified against the `v2` branch):**
- A scan target is a positional argument: `vet scan DIR`, `vet scan pkg:npm/name@1.2.3`, `vet scan oci://IMAGE`, `vet scan image.tar`, `vet scan <repo URL>`. There is no `-D`, `--lockfiles`, `--purl`, `--image` or `--github`. `--exclude GLOB` skips paths.
- Reports: `--report FORMAT=PATH` (`json`, `jsonl`, `sarif`, `markdown`, `pr-comment`, `cyclonedx`, `gitlab`, `bitbucket`), `-o FORMAT` for stdout. No `--report-json`, `--report-cdx`, `--report-sync`, `--report-defect-dojo`, `--report-html`.
- Gate: `--fail-on SEVERITY` or a rule in `--policy FILE`. No `--filter`, `--filter-suite`, `--filter-fail` or `--exceptions`. A suppression in the policy file replaces an exception.
- Malware checks always run. No `--malware` or `--malware-query`. `vet inspect malware` became `vet scan pkg:...`.
- Auth: `vet auth login`, `vet auth status`, `vet auth logout`, with `SAFEDEP_API_KEY` and `SAFEDEP_TENANT_ID`. No `vet cloud`.
- No `vet query`, `vet code`, `vet ai discover`, `vet server mcp`. Saved scans: `vet report list/show/diff/finding show`. Code usage is on by default in builds with CGO (every install channel). `plugins.codeusage.enabled: false` turns it off. AI tools on a machine: `vet endpoint audit`.
- vet sends no scan report to SafeDep Cloud yet. It sends endpoint audit package sightings (`vet endpoint audit`).

**Cloud SQL query:** the canonical CLI is `safedep query exec --sql` (the `safedep` CLI, v2, JOIN-based; schema catalog at `control-tower/services/query/v2/catalog/catalog.go`, which documents tables, columns, indexed-anchor rules, and join edges). vet has no cloud query command. `safedep query` authenticates non-interactively via `SAFEDEP_API_KEY` + `SAFEDEP_TENANT_ID` env vars, or `safedep auth login [--api-key --api-key-value <key>]`. `--api-key` is a boolean flag; the key value goes in `--api-key-value`. Bare `safedep auth login` runs an OAuth device flow and ignores the env vars.

**pmg:** free community API, no account or API key. Supported managers: `npm`, `pnpm`, `yarn`, `bun`, `aube`, `npx`, `pnpx`, `aubx`, `aubr`, `pip`, `pipx`, `poetry`, `uv`, `uvx`, plus experimental `go` and `cargo` (pmg `README.md`). The sandbox is off by default (`sandbox.enabled: false`). The network mode defaults to `audit` (`sandbox.network_mode`). Network policy, `pmg sandbox profile propose`, and the action's `network-profile` input need PMG v0.33.0 or later. `pmg sandbox exec` uses the `exec` profile, which allows every destination, and Bubblewrap refuses it. An agent preset host rule beats the catch-all deny `*:*`. The dependency cooldown is on by default with a 2-day window (`config/config.go`), and covers npm, PyPI, Go, and Cargo. npm and PyPI strip in-window versions from registry metadata only. Cargo strips the index and also checks each `.crate` download. Go checks the `.zip` download only and never changes the version list (`proxy/interceptors/*_cooldown.go`). After `pmg setup install`, `which npm` resolves to the shim under the XDG data dir (`~/.local/share/safedep/pmg/bin/npm` on Linux; not "pmg"). `~/.pmg/bin` is the pre-XDG legacy path (`internal/shim/shim.go`), not current. Config at `config.yml`. Proxy mode has interceptors for npm, PyPI, Go modules and Cargo (`proxy/interceptors/`). The persistent proxy (`pmg proxy start --daemon`) serves every supported package manager in one process. `--enforce` adds Linux kernel routing, and `--enforce-namespaces redirect` adds the container redirect (`docs/persistent-proxy.md`). The `safedep/pmg` action from v0.34.0 is one step: server mode and `enforce: auto` are the defaults, and its post step stops the proxy, writes the job summary with the proposed network profile, and fails the job on a block (`fail-on-violation`, `auto-stop`, `baseline` inputs). Do not add a `pmg proxy stop` step to a v0.34.0 example (`action.yml`, `docs/github-action.md`).

**vet GitHub Action:** `uses: safedep/vet@<commit SHA> # <release tag>`, set up with `vet ci init`, kept current with `vet ci update` or Dependabot. It fails a pull request by default only on an attack. Read the inputs from `action.yml` on the `v2` branch. `tenant-id` with `id-token: write` uses a workload credential; `api-key` with `tenant-id` uses a key. `safedep/vet-action` is deprecated: do not document it.

**Homebrew:** `pmg`, `gryph`, `xbom` are formulae (`brew install safedep/tap/<tool>`). vet is the cask `safedep/tap/vet@edge` while it is in pre-release (see `snippets/install-vet.mdx`). The unified `safedep` CLI is a **Cask**: `brew install --cask safedep/tap/cli`. Tap formulae are generated at release time and may not appear in the `homebrew-tap` repo tree, so trust each tool's README over the tap checkout.

**SafeDep CLI setup (verified against `safedep/cli` `README.md` and `docs/cmd/setup-install.md`):** the recommended install for an individual is the CLI, then one command. Install: `curl -fsSL https://pkg.safedep.io/cli | sh` (macOS, Linux), `irm https://pkg.safedep.io/cli.ps1 | iex` (Windows), the cask, or `npm install -g @safedep/cli`. The docs keep these in `snippets/install-safedep-cli.mdx`; import the snippet, do not copy the commands. `safedep setup install` signs in (or creates the account), installs pmg and vet for the current user, and sets up the use cases `packages`, `inventory` and `mcp` (skip with `--without`). The CLI installs only `safedep`, `pmg` and `vet`, not Gryph or xBom. It refuses with `EXISTING_INSTALL` when pmg or vet came from Homebrew or npm. PMG v0.39.0 and later read the shared SafeDep sign-in from the keychain, so `safedep auth login` signs PMG in. PMG v0.38.0 and earlier need `pmg cloud login`. `safedep auth profile list` is not implemented: do not document it. The tutorial is `get-started/quickstart`. Per-tool pages show the CLI path first and keep the per-tool path as a fallback. Fleet and MDM pages do not use the CLI yet.

**CI secret naming (standardized across docs):** secret/variable names are `SAFEDEP_CLOUD_API_KEY` and `SAFEDEP_CLOUD_TENANT_DOMAIN`; the env vars the tools actually read are `SAFEDEP_API_KEY` and `SAFEDEP_TENANT_ID`.

**Cloud policy:** the SafeDep default policy is revision 2 (`services/tenantpolicy/defaultpolicy/defaultpolicy.go`). It sets `scan_gate.fail_on: high`, `scan_gate.fail_on_attacks: fail`, and the license gate: `scan_gate.licenses.deny` holds nine GPL and AGPL ids, no allow list, `unknown: allow`. A tenant deny list replaces the default list. The check applies the SPDX rules of `dry/policy/spdxlicense`, so `gpl-3.0-only`, `GPL-2.0+` and `GPL-3.0-only AND MIT` fail revision 2. The trust scopes are `malware`, `cooldown`, `vulnerability`, `license` and `named-vulnerability` (CLI: `--scope vulnerability --vulnerability ID[:JUSTIFICATION]`). All `safedep policy`, `safedep audit`, `safedep project label`, `safedep project policy`, `safedep endpoint label` and `safedep endpoint policy` commands need safedep CLI v0.11.0 or later. PMG ignores `vulnerability`, `license`, `named-vulnerability` and the license gate. It sets no cooldown, so PMG uses its own `dependency_cooldown` until a tenant sets `package_admission.cooldown.min_age`. A field other than a license list that no layer set before a change counts as a change that loosens (`compareLeaf` in `direction.go`), so the first cooldown that a tenant sets loosens and sends a notice. The pull request check does not support the cooldown, treats `fail_on: info` as partial, and with `fail_on_attacks: fail` reports an unverified malware verdict without failing on it (`policygate/coverage.go`). The preview code `LOW_ENFORCED_COVERAGE` exists in the API, but Control Tower does not emit it. PMG fetches the policy in the background at most every 5 minutes (`PolicyFetchInterval`), not every 15. A failing pull request check shows the policy block; a passing check shows none (`report_policy.go`). The resolved policy carries the reason of a package rule, never its ticket or requester.

**Workload identity (GitHub Actions with no API key):** the endpoint of a workload is `gh:<owner>/<repo>`, never `gha/` (Control Tower `services/workload/preset.go`). `safedep workload rule create` sets only `--repository`, `--ref` and `--event` conditions (plus `--project-binding`, `--max-lifetime`). The server also accepts `environment`, `workflow_ref`, `job_workflow_ref` and `runner_environment`, but no CLI flag sets them. An installation without "Members: read" gives an unverified link with no error, and so no provider (`githubapp/services/installation_link_owner.go`). A reinstall creates a new provider, and the old rules do not apply. The PMG action selects OIDC with `tenant-id` and no `api-key`. The vet action has the same inputs.

**Editorial invariants:** no em-dashes anywhere in published pages; one Diátaxis mode per page (keep "Benefits / Why / Best Practices" explanation and advice out of how-tos); `broken-links` does not catch wrong commands, bad anchors, or dropped content (verify those by hand).
