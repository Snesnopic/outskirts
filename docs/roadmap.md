---
description: Where outskirts stands and where it is heading: what shipped recently, what is in progress, and what comes next on the way to 4.0.
---

# Roadmap

outskirts keeps the Periphery 3.x line working with current Xcode and Swift toolchains, and explores further from there. This page is updated by hand when a release ships or a priority changes; the [changelog](../CHANGELOG.md) lists every change, and each item links to its issue.

Issues carry a priority label, from `P1` (first) to `P3`.

## Published

Recent releases, newest first:

- **3.34.2** (2026-12-17): files and relative paths matched for a project reached through a symbolic link; a Tuist section in "Getting started".
- **3.34.1** (2026-12-16): Swift package scans refuse an unindexed configuration before building and `--print-commands` shows the index store they read; every variant without an index store is named; `fix --kind imports` announces its verification build; no format 1 warning for an empty configuration file.
- **3.34.0** (2026-12-14): unused imports removed by `fix --kind imports`, checked by a verification build, and `--preview 4.0` to try the planned 4.0 defaults, both as 4.0 previews; outskirts no longer runs the `core.fsmonitor` command of an analyzed repository.
- **3.33.0** (2026-12-08): configuration format 2 as a 4.0 preview (`version: 2`, strict validation, `extends`, `overrides`), `config migrate` and `config print`; Metal functions called through a `ShaderLibrary` value kept; unused imports of modules partly left out by `index_exclude` no longer reported.
- **3.32.0** (2026-12-02): notice release for 4.0: deprecation warnings, a notice on single-build Xcode scans, update notices bounded to the installed major, and the [migrating to 4.0](migrating-to-4.0.md) guide.
- **3.31.0** (2026-12-01): stable result ids and the `json-v2` format; version 3 baselines and `baseline migrate`; test-only code of local Swift packages in Xcode projects; `scan --print-commands`; `config check --check-project`; `fix` accepts `every_variant` scans.
- **3.30.0** (2026-11-29): opt-in exit codes v2 (`--exit-codes v2`) that tell results from failures; stable rule ids, `outskirts list-rules`, `--enable-rule` and `--disable-rule`; comma-separated variant lists.
- **3.29.0** (2026-11-27): code used only by tests reported as `testOnly` (`--report-test-only`); `--explain` names the files whose `#if` clauses keep a declaration.
- **3.28.2** (2026-11-26): no redundant public result for an explicit `public` member of a `package` type used by another module of the package.
- **3.28.1** (2026-11-25): no redundant public result for an explicit `public` member of an extension declared in another module than its type.
- **3.28.0** (2026-11-23): preview of the 4.0 variant scan (`--every-variant`), which builds every platform, configuration and condition variant and scans them together; `clear-cache` and eviction fixes.
- **3.27.0** (2026-11-20): unused parameters shadowed by `for`, `if let`, `case`, `catch` and closure bindings reported; trailing ignore comments on enum cases and empty extensions honored; unused system imports of generic projects; `--changed-lines` and `xcode` format fixes.
- **3.26.0** (2026-11-17): String Catalog keys decided by the index store on macOS, so plain `String` literals no longer keep a key; keys passed to generic subscripts retained; first-line positions of files with a byte order mark fixed.
- **3.25.0** (2026-11-15): commands run with an empty standard input and in their own process group, DerivedData keyed anew, targets of the same name in distinct projects kept apart, fewer false unused parameters, `exclude_targets` matched by module name, safer git handling for `--changed-since` and `fix`.
- **3.24.1** (2026-11-14): String Catalog keys passed through initializers, `??`, casts and subscripts retained; no assign-only result for a `let` assigned through a subscript; each codeclimate and gitlab-codequality issue gets its own fingerprint; configuration warnings shown with `--quiet`.
- **3.24.0** (2026-11-13): scan on the index of a build that just ran instead of building again, with a coverage check per target and platform and a freshness check against a git revision.
- **3.23.0** (2026-11-11): `outskirts fix` removes unused String Catalog keys, dry run by default; `--format agent` for coding agents.
- **3.22.0** (2026-11-10): `scan --explain`; build provenance attestations for the bottles and the archive; file patterns follow the volume's case sensitivity.
- **3.21.4** (2026-11-10): `Void` properties initialized for their side effect retained; unreadable index units reported; safer output, baseline, shell and cache handling.
- **3.21.3** (2026-11-10): Metal functions looked up through SwiftUI `ShaderLibrary` retained; redundant public no longer reports declarations used by `@inlinable` accessors.
- **3.21.2** (2026-11-09): retention fixes (property wrappers, generic `allCases`, preview helpers, protocol extension `main()`, First Responder actions); stable redundant public results; unused system imports on Linux.
- **3.21.1** (2026-11-09): platform conditional retention off by default, as in Periphery 3.8; two false positives fixed (parameters of requirements under `#if`, catalog keys looked up at runtime).
- **3.21.0** (2026-11-06): `retain_public` per module; warning (and `--strict-index`) when the index is older than the sources; `--version`, grouped help and shell completions; `appendInterpolation` workaround limited to Swift < 6.4.
- **3.20.0** (2026-11-05): prebuilt archive and bottles for macOS 15, 26 and 27; assign-only analysis without type annotations; platform `#if` retention limited to uncompiled clauses.
- **3.19.1** (2026-11-05): stale index units no longer cause random false positives when an index store is reused; the Swift package is named outskirts.
- **3.19.0** (2026-11-05): bounded build cache, orphaned folders evicted and `cache_max_size_gb`; types of `where Self ==` protocol extensions reported when unused.
- **3.18.1** (2026-11-04): documentation site at outskirts.dev/docs; job pool data race fixed and Swift 6 language mode; blocking strict self-scan in CI.
- **3.18.0** (2026-11-04): JSON Schema of the configuration file and `outskirts config check`; `--changed-since` and `--changed-lines` for pull request checks; `--quiet` prints nothing when there is no result ([#296](https://github.com/tiny-earth-moon/outskirts/issues/296)).
- **3.17.0** (2026-11-04): Metal functions analysis (`--detect-unused-metal-functions`); the build cache is keyed by the build arguments.
- **3.16.0** (2026-11-03): the project is renamed outskirts, with `periphery` kept as an alias; Linux is built and tested in CI.
- **3.15.0** (2026-11-03): `--relative-to`, baselines that only shrink (`--prune-baseline`, `--strict-baseline`), and the `sarif` format for GitHub code scanning.
- **3.14.0** (2026-11-02): unused generic parameters of types are opt-in (`--report-unused-type-parameters`).
- **3.13.0** (2026-11-01): Bazel mode removed.

## Compatibility

- 3.x releases only add: every new behaviour is opt-in, and defaults change in 4.0 only.
- The Periphery 3.8 command line, configuration keys, comment commands, output formats and exit codes keep working throughout 3.x.
- A deprecated option warns for at least one minor release before it is removed, and removal waits for a major release.
- The command that migrates the configuration and baselines is planned for a 3.x release, before 4.0. After 4.0 ships, 3.x is planned to stay on a maintenance branch with toolchain and crash fixes for at least three months, longer if usage calls for it.

## Next

In order, each one opt-in (planned, and may change):

- **Act on results**: `fix` covers unused String Catalog keys since 3.23.0; removing unused imports is available as a preview, see [Unused imports (4.0 preview)](fix.md#unused-imports-40-preview), and may change; redundant `public` follows once every variant is scanned.
- **Every variant**: available as a preview since 3.28.0, see [Every variant (4.0 preview)](troubleshooting.md#every-variant-40-preview). It scans the union of platform and configuration variants as an opt-in, the prerequisite for removing unused imports and declarations with `fix`.
- **New formats, opt-in in 3.x**: after exit codes v2 (`--exit-codes v2`, since 3.30.0), a distinct `json-v2` format with relative paths, baseline v3 with a `baseline migrate` command, and configuration v2. The migration of baselines is planned for a 3.x release before 4.0.
- **Trying 4.0 at once**: `--preview 4.0` turns on every variant, exit codes v2 and baseline v3 for the settings you do not give, and refuses the options removed in 4.0; planned for the next release, see [Migrating to 4.0](migrating-to-4.0.md#try-all-of-40-at-once).
- **Notice release**: one last 3.x minor planned to carry deprecation warnings (shown even with `--quiet`) and a call for feedback on `every_variant`.
- Opt-in analysis of enum cases only matched in patterns and never constructed.
- Prebuilt binaries beyond macOS 27.

## Toward 4.0

The 4.0 theme: what ships on any platform or configuration is used; everything else is reported with a stable id and can be removed safely. No date is set, and the list may change with feedback. 4.0 is planned no earlier than one full minor release after the notice release and the feedback it gathers. Envisaged for 4.0 (see [Migrating to 4.0](migrating-to-4.0.md) for what to do now):

- `every_variant` on by default, scanning Debug only; Release on request. For Swift packages, retention by platform name stays until the platforms of the manifest are built.
- Distinct, documented exit codes for results and for failures by default: exit codes v2, opt-in since 3.30.0.
- Baseline v3 for new files; older baselines are still read.
- Swift 6.2 as the minimum toolchain.
- Cleanup: remove `external_encodable_protocols`, the hidden `--no-color` flag and the Bazel shims, and a quieter index store mode.

Planned to stay unchanged in 4.0: the `json` format and the paths of the existing formats (the distinct `json-v2` format arrives in 3.x as an opt-in), and the CI fingerprints (SARIF, GitLab, Code Climate); a stable `id` field is added.

After 4.0, `fix` of unused declarations is planned as an opt-in in a 4.x release (4.1), with a mandatory verification rebuild.

Ideas and requests are welcome as [issues](https://github.com/tiny-earth-moon/outskirts/issues).
