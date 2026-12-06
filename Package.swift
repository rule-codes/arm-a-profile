// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "arm-a-profile",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "ARM A Profile",
            targets: ["ARM A Profile"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/arm", branch: "main"),
        .package(url: "https://github.com/rule-codes/cpu", branch: "main", traits: ["BinarySerializer"]),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
    ],
    targets: [
        .target(
            name: "ARM Shims",
            dependencies: []
        ),
        .target(
            name: "ARM A Profile",
            dependencies: [
                .product(name: "ARM", package: "arm"),
                .target(name: "ARM Shims"),
                .product(name: "CPU", package: "cpu"),
                .product(name: "Binary", package: "binary"),
            ]
        ),
        .testTarget(
            name: "ARM A Profile Tests",
            dependencies: [
                .target(name: "ARM A Profile"),
                .product(name: "Binary", package: "binary"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
