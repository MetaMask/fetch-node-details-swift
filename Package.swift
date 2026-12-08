// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// Platform rationale (EMBED-1819):
// - Raised tools-version from 5.3 → 5.9 so we can use current SPM features on Xcode 15+.
// - Kept iOS 14 / macOS 10.15 (Catalina): Package.swift already required iOS 14, and async
//   URLSession APIs need macOS 10.15+. Raising further would force consumer app bumps without
//   a library need; podspec iOS is raised from 13 → 14 to match SPM.

import PackageDescription

let package = Package(
    name: "FetchNodeDetails",
    platforms: [
        .iOS(.v14),
        .macOS(.v10_15),
    ],
    products: [
        .library(
            name: "FetchNodeDetails",
            targets: ["FetchNodeDetails"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/attaswift/BigInt.git", from: "5.3.0"),
    ],
    targets: [
        .target(
            name: "FetchNodeDetails",
            dependencies: ["BigInt"],
            path: "Sources"
        ),
        .testTarget(
            name: "FetchNodeDetailsTests",
            dependencies: ["FetchNodeDetails"]
        ),
    ],
    swiftLanguageVersions: [.v5]
)
