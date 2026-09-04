# Repository instructions

These instructions are for the `larpantir x` repository.

## Repository purpose

Repo hold protected Roblox/Deepwoken Luau client script + source artifact:

- `px (1).luau` is the current packed release script.
- `PX Src  untouched.luaU` is the source-form Luau artifact.
- `README.md` contains the project note.

Keep two Luau artifacts consistent when change meant for both. If only one changed, say why. No treat generated/packed names as stable API names.

## Working rules

Read relevant source, callers, data flow, tests before changing behavior. Use:

`READ → TRACE → TEST → CHANGE → TEST → INSPECT`

Small, local changes only. Preserve existing behavior unless change intentionally breaks it. No invent executor/compiler/macro/runtime/compatibility claims. Mark unverified conclusions as hypotheses.

Use snake_case or camelCase for new Luau names; match surrounding code when editing. No unnecessary comments or abstractions. Preserve unrelated user changes.

## Roblox/Luau behavior

Guard access to services, character objects, remotes, modules, optional executor APIs. Fail closed when required state missing or ambiguous. Clean up connections, spawned tasks, temp instances, hook state.

When wrapping callbacks/hooks, forward `self`, every explicit arg, every callback arg. Detach paths must restore every hook installed; must tolerate partial init. No execute arbitrary payload closures or broaden runtime privileges while repairing.

Embedded upstream-comparison modules:

- `Game/InputClient` in `px (1).luau` near line 14403
- `Game/KeyHandling` in `px (1).luau` near line 16109
- `Game/Hooking` in `px (1).luau` near line 22633

Reference sources:

- https://git.blastbrean.com/lycoris/deepwoken-rewrite/src/branch/main/Game/InputClient.lua
- https://git.blastbrean.com/lycoris/deepwoken-rewrite/src/branch/main/Game/KeyHandling.lua
- https://git.blastbrean.com/lycoris/deepwoken-rewrite/src/branch/main/Game/Hooking.lua

## Luraph documentation and performance

Use active Luraph docs as authority for macro syntax and compiler behavior. v15 docs incompatible with v14; confirm compiler node/version before changing attributes or shims.

- Macros: https://lura.ph/dashboard/documents/macros
- v15 attributes and VM/preset control: https://lura.ph/dashboard/documents/v15
- Performance guidance: https://lura.ph/dashboard/documents/performance

Luraph macros = compile-time directives. When running unobfuscated source, macro shims must be global and inside `if not LPH_OBFUSCATED then`; prefer official Macro SDK when dev env needs complete shims. Shim preserves parsing/execution during dev but no reproduce protected compilation.

Macro args requiring constants must stay inline constant functions, strings, or numbers. No pass variable where constant required. In v15, `VM(NONE)` replaces legacy `LPH_NO_VIRTUALIZE`; `PRESET(FAST)` = documented perf-oriented preset; verify target version before using. No introduce legacy aliases from memory.

Performance/code-quality rules:

- Keep UI, rendering, drawing, physics, high-frequency code out of unnecessary virtualization when security trade-off acceptable; use documented per-function attribute, not disable protection whole script.
- Treat `RenderStepped`, `Heartbeat`, `Stepped`, metamethod hooks, tight polling loops as hot paths. Cache repeated table/service/property lookups, remove redundant work, no allocations inside per-frame callbacks.
- Prefer fewer instructions, local refs, bounded loops, event-driven updates over repeated scans or redundant nested indexing. Matters more after VM transformation.
- Measure source and protected builds separately. Source-only FPS/latency result no validate protected-build perf.
- Keep sensitive/authoritative logic protected; no use fast preset or `VM(NONE)` just to hide perf problem.
- After changing attribute or macro, test both unobfuscated shim path and protected compiler output for syntax, semantics, file size, load time, runtime regressions.

## LuaProt v3 macros

Current script provides parse-time fallbacks for `LPH_OBFUSCATED`, `LPH_ATTRIBUTES`, `ENCRYPT`, `VM` when protected compilation not active. Empty fallbacks = syntax shims only; no reproduce protected behavior.

Macros and protected calls in this repo:

- `LPH_OBFUSCATED` selects protected-compilation path.
- `LPH_ATTRIBUTES(VM(NONE))` applies `NONE` VM attribute to selected functions or module bodies.
- `LPH_ATTRIBUTES(ENCRYPT("LUAPROT", "LUAPROT"))` used before blacklist call.
- `LP_SECURE_REQUEST({ Url = <literal>, Method = ..., Headers = ..., Body = ... })` = protected HTTP request path.
- `LP_BLACKLIST(<literal>)` = protected blacklist path.

Keep protected request URLs and blacklist args in literal form required by active compiler. No add credentials, webhook secrets, HWIDs, or personal data to ordinary source. No replace protected calls with executor fallbacks unless change explicitly intended and verified. Use only additional macros documented by active LuaProt v3 compiler.

## Output standard

Professional, concise, information-focused output:

- Lead with result or blocker.
- Include only relevant `Change`, `Evidence`, `Validation`, and `Next` details.
- Use short bullets or compact paragraphs; no filler, repeated context, or play-by-play narration.
- Give exact file paths, line numbers, commands, and test results when relevant.
- Label claims `OBSERVED`, `DERIVED`, or `HYPOTHESIS` when status could be unclear.
- Mention failures and remaining work plainly; never imply unrun tests passed.
- Keep final responses as short as completeness allows.

## Validation

Before changes, run `git status --short --branch` and inspect relevant diff. After changes, run strongest available syntax or runtime checks, inspect output, run `git diff --check`. Standalone Lune run without Roblox globals = environment boundary only, not gameplay verification.

Report exact commands, results, remaining blockers. No claim test was run when it was not.

No commit, push, publish, deploy, or delete unless explicitly requested. When requested, stage only intended repo files, exclude unrelated untracked files, verify final remote and worktree state.
