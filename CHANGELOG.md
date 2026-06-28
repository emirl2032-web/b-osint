# Changelog

All notable changes to this project are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/) and this project adheres to
[Semantic Versioning](https://semver.org/).

## [0.1.0] — 2026-06-27

The first public release: a runnable, passive-by-default OSINT foundation.

### Added
- **Core engine** (zero dependencies): content-addressed entity graph, async
  investigation engine with concurrency, retries, caching, capability gating and
  fault isolation.
- **Universal Plugin SDK**: self-registering Python plugins with declared
  inputs/outputs/permissions/rate-limits, plus a polyglot **exec-plugin bridge**
  (JSON-over-stdio) so Rust/Go/JS/WASM binaries can be plugins.
- **Built-in plugins**: `dns` (DoH), `whois` (RDAP), `crtsh` (Certificate
  Transparency), `http_fingerprint`, `wayback`, `ioc_extract` (offline),
  `username_search` (opt-in).
- **Workflow engine**: dependency-graph (DAG) pipelines with concurrent levels,
  YAML/JSON load/save (dependency-free YAML subset), and built-in templates.
- **Local database**: single-file SQLite store with full-text search (FTS5).
- **Reporting**: JSON, CSV, Markdown and self-contained HTML (inline SVG graph).
- **CLI**: `investigate`, `plugins`, `workflow`, `search`, `archive`, `ioc`,
  `report`, `serve`, `completions` — colourful, progress-aware, stdlib-only.
- **REST API**: zero-dependency stdlib server (auth, rate limiting, pagination,
  CORS, OpenAPI) plus an optional FastAPI app and GraphQL endpoint.
- **SDKs**: in-process and HTTP Python SDK; alpha JavaScript SDK.
- **Web console**: zero-build single-file dashboard (investigate, interactive
  graph, plugins, API explorer).
- **Tests**: 122 tests, 90% coverage, fully offline and deterministic.

### Security
- Passive-by-default posture enforced in code; active plugins are opt-in.
- Capability gating for network, filesystem and subprocess access.
