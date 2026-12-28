# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Codebase Architecture

This repository contains documentation for SafeDep, built using Mintlify documentation platform.

### Information Architecture

> **Canonical IA:** `docs-ia.md` (mirrored to Notion). This section is the condensed
> operational copy — keep it in sync with `docs-ia.md` when the structure changes.

The documentation is organized into **7 tabs** — solution tabs at the core, plus supporting tabs:

1. **Get Started** — "What is SafeDep?" primer, quickstarts, core concepts
2. **Package Security** — block malicious packages at install time and in CI/CD, and scan any package, extension, or repo on demand before use (pmg, safedep CLI)
3. **AI Agent Security**: discover, audit, and control what AI agents access and run (the SafeDep MCP server that checks packages, Gryph, vet AI discovery)
4. **Visibility & Governance**: scan repos/SBOMs/CI/CD for risk; deploy fleet tooling; manage policy and cloud visibility (vet, xBom, SafeDep Cloud, Endpoint Hub, Endpoint Sync, Cloud Policy)
5. **Threat Intel**: use SafeDep's malicious-package data: the feed API (reports and campaigns, ThreatIntelService) and the Threat Intel MCP server for SOC agents. Subscription-gated (`FEATURE_THREAT_INTEL_FEED`)
6. **Reference** — exact syntax/APIs (vet query & policy, cloud policy, Endpoint Hub, API & automation)
7. **Community & Support** — community resources, FAQ and the changelog

> **Status:** the IA migration is complete. The 7-tab structure is live in `docs.json`, and all pages have moved to solution-aligned paths (`get-started/`, `concepts/`, `package-security/`, `ai-security/`, `governance/`, `threat-intel/`, `reference/`). Old paths (`vet/`, `pmg/`, `cloud/`, `apps/`, `scan/`, `xbom/`, `api-reference/`) are **redirects** in `docs.json` `redirects[]`, not live files. When you add or move a page, add its redirect there too.

### Governing Rules (how the IA evolves)

Every placement decision derives from these rules. Full rationale and page map: `docs-ia.md`.

- **R1 — One primary entry point.** New visitors meet a clear "What is SafeDep?" primer, not a tool catalog.
- **R2 — Capability ladder, not persona gate.** The journey runs: individual dev → team → org-wide governance. Navigation doesn't pin users to a tier. Features requiring SafeDep Cloud are marked with a `<Note>` callout — no structural separation.
- **R3 — Organize by solution, not by tool.** Tabs name the security outcome SafeDep delivers. Grammar test: "SafeDep solves ___" must complete naturally with the tab name.
- **R4: Concepts are first-class, atomic, linkable.** Each concept gets one dedicated page under Get Started › Core Concepts (`concepts/`). The twelve that exist: `malicious-package`, `vulnerability`, `policy`, `policy-resolution`, `labels`, `package-rules`, `policy-revisions`, `cel`, `sbom`, `tenant`, `endpoint`, `workload-identity`. `policy`, `cel` and `workload-identity` are flat pages. The four cloud policy concepts (`policy-resolution`, `labels`, `package-rules`, `policy-revisions`) sit in a nested "Cloud Policy" group, the last entry of Core Concepts. **Malicious-package *protection* is a solution (the Package Security tab), not a concept.** The concept is the malicious package itself, and `concepts/malicious-package` carries the user-facing detection story (how SafeDep classifies a package as malicious). Malysis/Malbase are **not** concept pages. They are internal infrastructure (R6). The Malysis *pipeline* is never a product tab. A productized Threat Intelligence offering gets its own solution tab (shipped as the **Threat Intel** tab, `threat-intel/`; see `docs-ia.md` §8). The rule protects pipeline vs product.
- **R5 — Progressive disclosure.** Tab depth is unlimited; groups handle it. A tab splits only when it covers fundamentally different security outcomes. The Reference tab is the only place for exhaustive lookup content.
- **R6 — docs.safedep.io is the guide layer.** Product-level technical reference (CLI flags, type definitions) lives in individual product repos. This site covers concepts, how-tos, and integration guides.
- **R7 — AI-agent consumability is first-class.** One concept per atomic page, predictable headings, stable URLs.
- **R8 — Every product has a landing page.** Each product (pmg, Endpoint Hub, Gryph) gets an overview page that summarizes what it does and links to its setup docs in order. A routing page, not a tutorial.
- **R9 — Personas inform voice and priority, not structure.** Navigate by need / use-case / Diátaxis mode — never by who the reader is. No persona journeys, gates, or "choose your role" router pages (marketing pattern, not docs). Personas only shape (1) page voice — who a page assumes as its reader — and (2) backlog priority — which use-cases ship first. Entry routing, where wanted, uses concrete use-case cards (Stripe-style), not roles. Buyer personas don't read docs.

**Test for any new page:** *What security outcome does this serve?* If the answer is "it documents tool X" rather than "it helps someone achieve Y," it is in the wrong place.

### Where does a new page go?

| If the page… | Tab | Example group |
|---|---|---|
| Defines a concept/term used across docs | Get Started | Core Concepts |
| Onboards a new user / routes entry points | Get Started | Introduction (product quickstarts co-locate with their product) |
| Covers malicious package blocking (install-time or CI/CD) | Package Security | Block at Install / Deploy to a Fleet / Block in CI and Servers |
| Covers evaluating a package/extension/repo before use (on-demand scanning) | Package Security | Scan Before Use |
| Covers AI agent discovery, audit, or control | AI Agent Security | Flat page list (no groups) |
| Covers scanning repos, SBOMs, CI/CD for risk | Visibility & Governance | Repository Scanning / Bill of Materials / CI/CD Integrations |
| Covers deploying vet or running vet tasks across endpoint fleets | Visibility & Governance | Repository Scanning (`governance/vet/mdm/overview`) |
| Covers endpoint inventory or org-wide access in SafeDep Cloud | Visibility & Governance | SafeDep Cloud / Endpoint Hub |
| Changes a cloud policy setting, package rule or policy module | Visibility & Governance | Cloud Policy (one subgroup per capability when there is more than one) |
| Connects or sets up a tool that enforces the cloud policy | That tool's outcome tab | The tool's group, with a card from Cloud Policy |
| Is an independent capability with its own data and workflow that the policy only references (for example a catalog of approved components) | Visibility & Governance | Its own group |
| Covers consuming the malicious-package feed (reports, campaigns, feed API) | Threat Intel | Getting Started / Use the Feed / Schema & Errors |
| Covers investigating an alert or an incident with an agent over the Threat Intel MCP server | Threat Intel | Connect an Agent |
| Is pure lookup (syntax, flags, API) | Reference | vet Query & Policy / Cloud Policy / Endpoint Hub / API & Automation |
| Is community/support | Community & Support | Community / Support |
| Records what SafeDep shipped (changelog) | Community & Support | Changelog (`changelog/<year>.mdx`: use the `writing-changelog` skill) |

A page appears in **exactly one** sidebar slot. To surface it from another tab, add an in-body `<Card>` — never a second nav entry.

### Product Philosophy

SafeDep is **open source first**. All core security tools (vet, pmg, xBom) are free, open source, and operate independently of SafeDep's commercial business. SafeDep Cloud provides optional hosted services and additional features for teams.

### Documentation Organization (Diátaxis Framework)

All documentation follows the **Diátaxis framework** with four content types:

1. **Tutorials** (`introduction.mdx`, `*/quickstart.mdx`) — Learning-oriented, hands-on. Live in Get Started or at the top of a solution tab.
2. **How-to Guides** — Live in the relevant solution tab (Package Security / AI Agent Security / Visibility & Governance):
   - CI/CD Integrations: GitHub, GitLab, Bitbucket, JFrog, DefectDojo
   - SBOM & Analysis: CycloneDX, dependency inventory, code analysis
   - API & Automation: TypeScript API usage, Terraform audits
3. **Reference** (`reference/`) — Technical specifications and lookup. All live in the **Reference** tab.
4. **Explanation / Concepts** (`concepts/`) — Conceptual understanding. Live in Get Started › Core Concepts (atomic, first-class, linkable — R4).

**Diátaxis → location quick map:** Tutorial → Get Started · How-to → relevant solution tab · Reference → Reference tab · Explanation → Get Started › Core Concepts.

### File Structure

```
/
├── docs.json              # Mintlify config: navigation, theme, SEO, redirects[]
├── docs-ia.md             # Canonical living IA document (← update §7 when pages change)
├── docs-ia-proposal.md    # Design/decision record (benchmarks, rationale)
├── styles.css             # Custom styling
│
├── introduction.mdx       # Home: "What is SafeDep?" (Get Started)
├── get-started/           # Quickstart, cli-tools, entry points (Get Started)
├── concepts/              # Atomic concept pages → Get Started › Core Concepts
├── package-security/      # Package Security tab content (incl. pmg/)
├── ai-security/           # AI Agent Security tab content
├── governance/            # Visibility & Governance tab content (vet/, xbom/, cloud/, integrations/)
├── threat-intel/          # Threat Intel tab content (feed API and MCP server guides; subscription-gated)
├── reference/             # Reference tab content
├── community.mdx, faq.mdx # Community & Support tab
│
├── images/                # Static images and screenshots
├── logo/                  # Brand assets
└── snippets/              # Reusable MDX content blocks
```

**Path convention:** every page lives under its solution-aligned prefix (`get-started/`, `concepts/`, `package-security/`, `ai-security/`, `governance/`, `threat-intel/`, `reference/`). The old tool-shaped paths (`vet/`, `pmg/`, `cloud/`, `apps/`, `scan/`, `xbom/`, `api-reference/`) no longer hold files — they exist only as `redirects[]` entries in `docs.json`. **When you move or rename a page, add a `{ "source": "/old", "destination": "/new" }` redirect** and update internal links, then run broken-links.

## Common Development Commands

```bash
# Install Mintlify CLI globally
npm i -g mintlify

# Start development server (runs at http://localhost:3000)
mintlify dev

# Troubleshoot dependencies
mintlify install
```

**Important:** All Mintlify commands must be run from the repository root where `docs.json` is located.

## Before you write or edit (hard-won rules)

These four rules prevent the mistakes that recur most. They are not optional.

1. **Verify every product fact against the source, never from docs or memory.** Commands, flags, hosts, env vars, install methods, supported ecosystems, and version behavior *drift* — and the docs themselves have shipped wrong ones. The sibling product repos are checked out next to this one under `../`: `vet`, `pmg`, `safedep-cli`, `control-tower`, `xbom`, `homebrew-tap`. Read the relevant `README.md` / source (e.g. `vet/scan.go`, `pmg` README, `control-tower/services/query/v2/catalog`) before asserting a command or flag. The skill's `products.md` has a "Verified facts & gotchas" appendix with the known traps. If you cannot verify a claim, say so in the page rather than guess.

2. **No em-dashes. Run stop-slop.** Never use `—` anywhere (use commas, colons, parentheses, or two sentences). Cut hype adjectives, throat-clearing intros, and lines that restate the page title or `description`. Prefer plain words and short sentences.

3. **One Diátaxis mode per page.** A how-to or tutorial must not carry "Benefits", "Why use…", hollow benefit-card groups, or generic "Best Practices"/advice accordions — that explanation/marketing drift belongs in a concept page or gets cut. Reference pages stay terse. Exhaustive CLI flag tables, SDK code, and tool internals belong in the product repo (R6) — link to them, don't restate.

4. **`broken-links` and an em-dash grep do not prove correctness.** They pass whether or not a command is real, an in-page link resolves, or content was silently dropped. Verify commands against source, anchors against the target page's headings, and (after any trim) that no procedural content was lost. When editing in bulk, read the diff.

5. **`introduction.mdx` mirrors the current positioning.** These docs are the source of truth that AI agents (including the SafeDep skill) consume. When SafeDep's positioning changes on safedep.io, update `introduction.mdx` and the tab overview intros in the same wave; stale positioning here means agents answer with stale positioning.

## Documentation Writing Guidelines

### Plain language (ASD-STE100)

All prose must follow **[ASD-STE100 Simplified Technical English](https://www.asd-ste100.org/)** rules. These docs serve human readers and AI agents; STE makes sentences unambiguous for both.

- **Short sentences.** One instruction per sentence. One sentence per numbered step. Keep most sentences under 25 words.
- **Active voice, imperative mood for procedures.** "Run the script as root", not "the script should be run as root".
- **Present tense.** "PMG blocks the package", not "PMG will block".
- **One word, one meaning.** Use the same verb for the same action everywhere (install, run, set, remove). Do not use metaphorical or figurative verbs for technical actions (avoid "land", "flip", "drop", "spin up").
- **Simple approved words.** Prefer: use (not utilize), set (not configure unless a config file), start (not initiate), stop (not terminate), before (not prior to), if (not in the event of).
- **No hedging or filler.** Cut "basically", "simply", "just", "it is worth noting".
- **Noun consistency.** Use product and object names exactly as they appear in the product (PMG, SafeDep Cloud, Package Guard). Do not vary them for style.
- **Descriptive linking.** Link text names the destination ("MDM scripts README"), never "click here" or "this page".

All content must follow the **[Diátaxis framework](https://diataxis.fr/)** principles. Before creating or editing content:

1. **Identify the content type** - Determine which quadrant your content belongs to:
   - **Tutorial**: Teaching through hands-on practice for beginners (e.g., quickstart guides)
   - **How-to Guide**: Solving specific problems with step-by-step instructions (e.g., integrations)
   - **Reference**: Technical specifications for lookup (e.g., API docs, filtering syntax)
   - **Explanation**: Conceptual understanding of "why" (e.g., architecture, design decisions)

2. **Write in the appropriate style**:
   - Tutorials: Learning-oriented, safe to fail, build confidence
   - How-to Guides: Problem-oriented, goal-focused, practical steps
   - Reference: Information-oriented, comprehensive, minimal explanation
   - Explanation: Understanding-oriented, theoretical, connects concepts

3. **Don't mix content types** - Each document should serve one purpose

### Content Standards

**File Naming:**
- Use kebab-case: `github-code-scanning.mdx`, `why-vet.mdx`
- Be specific and descriptive (avoid generic names like `guide.mdx`)

**Frontmatter (required):**
```yaml
---
title: Descriptive Page Title
description: "Clear, searchable description under 160 characters"
---
```

**Structure:**
- Start with frontmatter (no H1 header - Mintlify handles titles from frontmatter)
- Use H2 (`##`) for main sections, H3 (`###`) for subsections
- End with related links using `<CardGroup>` components

**Mintlify Components:**
- `<CardGroup>` and `<Card>` - Related links and navigation
- `<Steps>` - Sequential processes
- `<Tabs>` - Alternative approaches
- `<AccordionGroup>` - Optional details
- `<Info>`, `<Warning>`, `<Tip>`, `<Note>` - Callouts

**Code Examples:**
- Always test code examples before including them
- Use appropriate language tags for syntax highlighting
- Include comments for complex parts
- Provide complete, runnable examples when possible

### Navigation Updates

When adding new pages, update `docs.json`:
1. Consult the "Where does a new page go?" table above to pick the correct tab and group
2. Find that tab and group in the `navigation.tabs` array
3. Add the page path (without `.mdx` extension) to the `pages` array
4. New files should use goal/topic-based paths (see File Structure above)

Example — adding a new CI/CD integration guide:
```json
{
  "tab": "Visibility & Governance",
  "groups": [
    {
      "group": "CI/CD Integrations",
      "pages": [
        "governance/integrations/overview",
        "governance/integrations/github-code-scanning",
        "governance/integrations/new-platform"  // ← new page at a solution-aligned path
      ]
    }
  ]
}
```

After every `docs.json` change, run broken-links: `bunx -b mintlify broken-links` (or `node_modules/.bin/mintlify broken-links` if installed). Only the three pre-existing `essentials/` failures are expected; any others are yours to fix.

## Development Notes

- All content uses **MDX format** for enhanced markdown capabilities
- Images go in `images/` directory - optimize before committing
- Reusable content blocks go in `snippets/` directory
- The `essentials/` directory contains Mintlify usage examples (not part of main docs navigation)
- Use descriptive alt text for all images (accessibility)
- Test all external links before committing
- Write for international audiences (clear, accessible language)

## Common Tasks

**Adding a new How-to Guide:**
1. Use the placement table ("Where does a new page go?") to pick the correct tab and group
2. Create the file at a **solution-aligned path** (e.g., `governance/new-platform-integration.mdx`, not `vet/guides/new-integration.mdx`)
3. Add frontmatter with title and description
4. Structure with clear step-by-step instructions (Diátaxis: How-to)
5. Include practical code examples
6. Update `docs.json` under the correct solution tab and group
7. Run `node_modules/.bin/mintlify broken-links` to verify no broken links

**Adding a concept page:**
1. Create the file at `concepts/<topic>.mdx` (e.g., `concepts/policy.mdx`)
2. Add to Get Started › Core Concepts in `docs.json`
3. Focus on explaining "what this is and why it matters" — no step-by-step instructions (Diátaxis: Explanation)
4. Make it atomic: one concept, one page, stable URL for linking
5. Update `docs-ia.md` §7 to include the new page, and update the Notion mirror

**Updating API Reference:**
1. Modify files in `api-reference/`
2. Ensure technical accuracy and completeness
3. Keep explanations minimal (reference, not tutorial)
4. Update OpenAPI specs if applicable

## Solution-Based Organization

The docs site is organized by **security outcome** rather than by tool. Users navigate to what they want to accomplish; the tools appear one level deeper.

When adding new content:
- **Don't** create new tool-specific tabs or top-level groups
- **Do** add pages to the appropriate solution tab using the placement table above
- Think about the security outcome, not the tool being documented
- If a page logically surfaces in multiple tabs, pick the primary home and add in-body `<Card>` links from the secondary location — never duplicate the nav entry
