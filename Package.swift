// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-did",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "W3C DID", targets: ["W3C DID"]),
        .library(name: "W3C DID JSON", targets: ["W3C DID JSON"]),
        .library(name: "W3C DID Form", targets: ["W3C DID Form"]),
    ],
    traits: [
        .trait(name: "JSON", description: "W3C DID JSON: each identifier as a JSON string, over json"),
        .trait(name: "Form", description: "W3C DID Form: each identifier as a form value, over form"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/form", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
    ],
    targets: [
        .target(
            name: "W3C DID",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications")
            ]
        ),
        .target(
            name: "W3C DID JSON",
            dependencies: [
                .target(name: "W3C DID"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["JSON"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .target(
            name: "W3C DID Form",
            dependencies: [
                .target(name: "W3C DID"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Form"])),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
            ]
        ),
        .testTarget(
            name: "W3C DID Tests",
            dependencies: [
                .target(name: "W3C DID")
            ]
        ),
        .testTarget(
            name: "W3C DID JSON Tests",
            dependencies: [
                .target(name: "W3C DID"),
                .target(name: "W3C DID JSON"),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ]
        ),
        .testTarget(
            name: "W3C DID Form Tests",
            dependencies: [
                .target(name: "W3C DID"),
                .target(name: "W3C DID Form"),
                .product(name: "Form", package: "form", condition: .when(traits: ["Form"])),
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
