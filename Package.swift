// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "amazon-creators",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Amazon Creators", targets: ["Amazon Creators"]),
        .library(name: "Amazon Creators HTTP Client", targets: ["Amazon Creators HTTP Client"]),
        .library(name: "Amazon Creators Test Support", targets: ["Amazon Creators Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Amazon Creators HTTP Client: requests signed in with Login with Amazon, over http-client"),
        .trait(name: "Generator", description: "Amazon Creators Generator: writes the Generated folders from the description in Tests/Fixtures"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/amazon-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
        .package(url: "https://github.com/rule-codes/gs1-general-specifications-standard", branch: "main", traits: ["JSON"]),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6749", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Decimal", "Macros"]),
        .package(url: "https://github.com/rule-codes/oauth", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-interfaces/amazon-login", branch: "main"),
    ],
    targets: [
        .target(
            name: "Amazon Creators Types",
            dependencies: [
                .product(name: "Amazon", package: "amazon-publications"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Amazon Creators",
            dependencies: [
                .target(name: "Amazon Creators Types"),
                .product(name: "Amazon", package: "amazon-publications"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Amazon Creators HTTP Client",
            dependencies: [
                .target(name: "Amazon Creators"),
                .product(name: "Amazon", package: "amazon-publications", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Amazon Login", package: "amazon-login", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Amazon Creators Test Support",
            dependencies: [
                .target(name: "Amazon Creators")
            ]
        ),
        .executableTarget(
            name: "Amazon Creators Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Amazon Creators Tests",
            dependencies: [
                .target(name: "Amazon Creators"),
                .target(name: "Amazon Creators HTTP Client"),
                .target(name: "Amazon Creators Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "File System", package: "file-system"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "Amazon Login", package: "amazon-login", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "Amazon Creators Test Support Tests",
            dependencies: [
                .target(name: "Amazon Creators"),
                .target(name: "Amazon Creators Test Support"),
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
