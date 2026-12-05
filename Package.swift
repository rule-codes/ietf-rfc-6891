// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-6891",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 6891", targets: ["IETF RFC 6891"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1035", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
    ],
    targets: [
        .target(
            name: "IETF RFC 6891",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 1035", package: "ietf-rfc-1035"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Binary", package: "binary"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 6891 Tests",
            dependencies: [
                .target(name: "IETF RFC 6891")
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
