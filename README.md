# fetch-node-details-swift

Swift package that fetches Web3Auth / Torus node details (SSS, RSS, and TSS endpoints) for Embedded Wallets.

Repository: [`MetaMask/fetch-node-details-swift`](https://github.com/MetaMask/fetch-node-details-swift)  
Current version: **9.0.2**

This is a leaf library. It has no internal Web3Auth library dependencies. Consumers include `torus-utils-swift`, `web3auth-swift-sdk`, and (via native pods) `web3auth-flutter-sdk`.

## Requirements

- iOS 14.0+ / macOS 10.15+
- Swift 5.9+
- Xcode 15+

## Installation

### Swift Package Manager

```swift
.package(url: "https://github.com/MetaMask/fetch-node-details-swift.git", from: "9.0.2")
```

Then add `FetchNodeDetails` to your target dependencies.

### CocoaPods

```ruby
pod 'Torus-fetchNodeDetails', '~> 9.0.2'
```

> **Note:** CocoaPods trunk currently publishes through `8.0.1`. Git tag `9.0.1` already exists on master before this stack upgrade, so this PR advances the podspec to **9.0.2**. Publish `9.0.2` to trunk after merge so consumers can stop using a local podspec.

## Usage

```swift
import FetchNodeDetails

let manager = NodeDetailManager(network: .SAPPHIRE_MAINNET)
let details = try await manager.getNodeDetails(
    verifier: "google",
    verifierID: "user@example.com"
)

print(details.getTorusNodeEndpoints())
print(try await manager.getMetadataUrl())
```

Optional parameters match the web FND client:

```swift
let manager = NodeDetailManager(
    network: .SAPPHIRE_MAINNET,
    buildEnv: .production,
    keyType: .secp256k1,
    sigType: .ecdsaSecp256k1
)
```

## Development

```bash
swift package resolve
swift build
swift test
swiftlint lint --strict --config .swiftlint.yml
```

## Release

1. Update `Torus-fetchNodeDetails.podspec` `version` and `CHANGELOG.md`.
2. Merge to `master`.
3. Create an annotated git tag that matches the podspec version (for example `9.0.2`).
4. Push the tag. The `Release` workflow creates a GitHub Release and runs `pod trunk push` when `COCOAPODS_TRUNK_TOKEN` is configured.

## License

BSD 3-Clause. See [`License.md`](License.md).
