# three.mbt (opraying fork)

`opraying/three` is our fork of `moonbit-community/three.mbt` (upstream
three.js r187 port, MIT), adapted to run on **both** targets: JS (upstream
behavior, the reference) and native (MoonBit native over
`opraying/webgpu`, `@gpu`). The native adaptation is recorded as numbered
phases in `mbt-platforms/GPU_STACK_CONSOLIDATION_PLAN.md` §3.1 — that
ledger is authoritative for what changed vs upstream and why.

## Layout

| Path | Role |
| --- | --- |
| `src/` | Upstream package tree (core, math, loaders, nodes, renderers, addons, …). Native support lives in `#cfg(target = "native")` twins and `*_native_helpers.mbt` / `*_native_stubs.mbt` files alongside the shared `.mbt` logic |
| `examples/` | Upstream-port examples (ocean shipped with the port) |
| `diff/` | Differential test harnesses against upstream JS |
| `repro/` | Upstream repros |
| `tools/` | Upstream tooling |

## Invariants

- **JS is the oracle**: shared logic must keep exact upstream semantics;
  native divergences (sync promises, abort-on-throw, snapshot interpolants,
  DOM stubs) are documented in code at the twin site and summarized in the
  consolidation ledger. Never change shared logic to suit native unless
  the JS tests still pass unchanged.
- **Whole-module dual-target green**: `moon check --target native` and
  `--target js` at the repo root must both be 0 errors; the native smoke
  suite (`src/renderers/webgpu/smoke`) must stay green.
- **Fork hygiene**: upstream remote is fetch-only; pushes go to the fork
  remote (`opraying/three.mbt`) after gates pass. Local commits during
  high-frequency development are fine — batch-push when ready.
- **No manual version bumps**: `moon.mod` version changes ride the
  mbt-workspace release flow, not local edits. Module renames are
  ledger-recorded, breaking changes.
- **No machine-local paths** in tracked files (`moon.mod`, `moon.pkg`,
  sources): resolve the local registry from the environment.

## Forced Recipes

| # | Situation | Command (from repo root) | Forbidden substitutes |
| --- | --- | --- | --- |
| R1 | Env | `export MOON_HOME="$(cd ../../mbt-platforms/local-registry/moon-home && pwd)"; unset MOON_WORK` | other checkouts' `moon.work` |
| R2 | Whole-module check | `moon check --target native && moon check --target js` | per-package loops as the only gate |
| R3 | Smoke suite | `moon test --target native src/renderers/webgpu/smoke` | — |
| R4 | Package tests | `moon test --target native <pkg>` + `--target js <pkg>` | skipping the JS run (JS is the oracle) |
| R5 | Formatting | surgical edits only | `moon fmt` across whole packages (reformats upstream style) |

## Guardrails

- **Stub discipline**: native abort stubs go in `*_native_stubs.mbt` with
  the house message; twins replace them in place. When several agents or
  sessions edit one stubs file concurrently, stage filtered patches per
  section — never sweep sibling WIP into a phase commit.
- **Abort twins**: native throw helpers abort with the upstream message
  (uncatchable on native, consistent with prior phases); error-path
  assertions stay JS-only.
- **Perf-sensitive paths** (texture upload, pipeline creation) keep the
  existing structure; optimize only with smoke evidence.

## Workspace & Temporary Files

- **Shared workspace**: builds resolve `opraying/*` pins from the local
  registry (`MOON_HOME` above). The cocos-app workspace references this
  checkout directly as a member — local changes are picked up with no
  version bump; do not edit registry caches instead.
- **Temp files (`scratchpad/`)**: put logs, fixtures, screenshots and
  probes in `scratchpad/` (gitignored) — never `/tmp`. Never commit it.

## Development & Release Workflow

- **Daily loop**: load env → edit twins/shared logic → package check +
  tests (native and JS) → smoke suite when touching renderers →
  `moon check` both targets → phase commit (`Native-target support
  (phase N): …`, next free number from `git log`) → ledger entry in
  `mbt-platforms/GPU_STACK_CONSOLIDATION_PLAN.md` §3.1.
- **Upstream sync**: fetch upstream, rebase phases, re-run R2/R3/R4 + the
  diff harnesses, then push the fork. Never push to upstream.
