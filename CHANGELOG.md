# Changelog

All notable changes to this project are documented here.

## v0.5.0

Security-driven dependency refresh, plus a regeneration from `googleapis`
`master` as of 2026-12-19. **Minor breaking change:** consumers need
`grpc >= 1.1` (with the Gun adapter that also means `gun ~> 2.7.0`) and
Elixir `~> 1.18`.

### Dependencies & tooling
- `grpc` `~> 1.0` → `~> 1.1`. Every `grpc_core` 1.0.x release is affected by
  CVE-2026-121808 (memory exhaustion via compressed terms in the Erlpack codec);
  the fix first shipped in 1.1.0.
- `protobuf` `~> 0.17` now also requires `>= 0.17.1`, which fixes
  CVE-2026-104635 (uncontrolled recursion when JSON-decoding self-referential
  messages).
- Minimum Elixir raised to `~> 1.18`, matching what the dependencies already
  declare (`googleapis` `~> 1.18`, `protobuf` `~> 1.16`).

### Regenerated protos
Additive only — 108 new modules, none removed. Highlights:
- Bigtable v2 session RPC messages (`Session*`, virtual RPC requests) and
  Admin v2 memory layers (`MemoryLayer`, `Get`/`List`/`UpdateMemoryLayer`)
- Cloud Tasks v2 `BatchCreateTasks`/`BatchDeleteTasks`, CMEK config and
  `HttpTarget` overrides
- Secret Manager v1 backups, managed rotation (`RotateSecret`,
  `EnableManagedRotation`) and the new `SecretOperationsService`
- Cloud KMS v1 trusted-key-wrapped import/export of crypto key versions
- Pub/Sub v1 `Compression`, `PubsubClientTelemetry`, `CompiledProtoSchema`
- BigQuery v2 Arrow types, `ObjectStorageStats`, `Replica`; reservation
  `UpdateReservationGroup`

### Internal
- `update-protos.sh`: install and use the `protoc-gen-elixir` version locked in
  `mix.lock` instead of whatever escript happens to be installed (a stale
  escript from another Elixir install was picked up silently); the automatic
  install no longer aborts the script when no plugin exists yet; all paths are
  quoted so a checkout directory containing spaces is safe; the output is run
  through `mix format`; fallback `protoc` download bumped 33.1 → 37.1.
- Added GitHub Actions CI: tests on Elixir 1.18/OTP 27, 1.18/OTP 28 and
  1.20/OTP 29 and against the newest admitted dependency versions, plus
  formatting, `mix.lock` hygiene, Hex advisories, docs and package builds.
  Pushing a `v*` tag publishes to Hex.
- Tests now sweep every generated module for dangling message/RPC type
  references and for collisions with dependency modules, instead of
  spot-checking a few.
- README: the installation snippet now includes the `gun` adapter `grpc` needs.

## v0.4.0

Regenerated from the latest `googleapis` definitions and modernized the
toolchain. **Minor breaking change:** consumers must move to `grpc ~> 1.0`.

### Dependencies & tooling
- `protobuf` `~> 0.15` → `~> 0.17`
- `grpc` `~> 0.11.5` → `~> 1.0`
- `ex_doc` `~> 0.39` → `~> 0.40`
- Minimum Elixir raised to `~> 1.15`

### Shared types now inherited from dependencies (no longer generated here)
This fixes duplicate-module collisions in apps that also depend on these packages:
- `Google.Protobuf.*` — provided by `:protobuf`
- `Google.Api.*`, `Google.Rpc.*`, `Google.Type.*`, `Google.Longrunning.*`,
  `Google.Bytestream.*`, `Google.Geo.*` — provided by `:googleapis`
  (pulled in transitively by `grpc`)
- Exception: the `google.api` monitoring types `:googleapis` omits
  (`MetricDescriptor`, `MonitoredResource`, `Distribution`, `LabelDescriptor`)
  are still generated locally.

Module names are unchanged, so application code referencing `Google.Rpc.Status`,
`Google.Type.*`, etc. keeps working — those types just resolve to the dependency.

### Added
- Google IAM v1 (`google.iam.v1`) — policy / `SetIamPolicy` / `GetIamPolicy` types
- Long-Running Operations (`google.longrunning`)
- Cloud Logging v2 (`google.logging`)
- Confirmed BigQuery Storage v1 coverage

### Internal
- `update-protos.sh`: prefer system `protoc` (pinned download fallback via
  `PROTOC_VERSION`), resolve `protoc-gen-elixir` past asdf/rtx shims, and flatten
  the duplicated package directories emitted by `protobuf >= 0.16`.
- `.formatter.exs`: import `:protobuf` formatter rules so generated `*.pb.ex`
  files pass `mix format --check-formatted`.
- Added smoke tests guarding against collision and coverage regressions.
