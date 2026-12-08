# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [9.0.2] - 2026-12-08

### Changed
- Raised `swift-tools-version` from 5.3 to 5.9; podspec `swift_version` matches ([EMBED-1819](https://consensyssoftware.atlassian.net/browse/EMBED-1819)).
- Raised CocoaPods iOS deployment target from 13.0 to 14.0 to match `Package.swift`.
- Aligned BigInt CocoaPods constraint to `~> 5.3.0` (SPM already used `from: "5.3.0"`).
- Updated homepage / source coordinates to `MetaMask/fetch-node-details-swift`.
- Hardened CI: SHA-pinned actions, pinned `macos-15` + Xcode 16.4, SwiftLint, CodeQL.
- Added Dependabot, CODEOWNERS, release workflow, and regenerated `Package.resolved`.
- Removed empty `package-lock.json`, `Sources/.DS_Store`, legacy Linux XCTest manifests, and the obsolete `cocoapods/` example app.

## [9.0.1] - 2026-09-02

### Changed
- Aligned FND constants with the latest `@toruslabs/constants` / FND web release ([EMBED-406](https://consensyssoftware.atlassian.net/browse/EMBED-406)).
- `NodeDetailManager` uses `FND_SERVER_MAP` / `LEGACY_METADATA_MAP` and accepts optional `buildEnv`, `keyType`, and `sigType`.

### Deprecated
- Per-network `signerMap` and `metadataMap` in favor of the new build-env maps.

### Note
- Git tag `9.0.1` was cut while the podspec still said `8.0.1`. Use `9.0.2` for a tag/podspec/trunk-aligned release.

## [8.0.1] - 2025-01-14

### Changed
- Version bump for CocoaPods / SPM consumers.

## [8.0.0] - 2024

### Changed
- Public API uses `Web3AuthNetwork` (see package history / prior releases).

[Unreleased]: https://github.com/MetaMask/fetch-node-details-swift/compare/9.0.2...HEAD
[9.0.2]: https://github.com/MetaMask/fetch-node-details-swift/releases/tag/9.0.2
[9.0.1]: https://github.com/MetaMask/fetch-node-details-swift/releases/tag/9.0.1
[8.0.1]: https://github.com/MetaMask/fetch-node-details-swift/releases/tag/8.0.1
[8.0.0]: https://github.com/MetaMask/fetch-node-details-swift/releases/tag/8.0.0
