// swift-tools-version:6.2

import PackageDescription



extension String {
    static let iso639: Self = "ISO_639"
}

extension String { var tests: Self { self + " Tests" } }

extension Target.Dependency {
    static var iso639: Self { .target(name: .iso639) }
    static var standards: Self { .product(name: "Standard Library Extensions", package: "swift-standard-library-extensions") }
    //static var incits_4_1986: Self { .product(name: "ASCII Primitives", package: "swift-ascii-primitives") }
    static var standardsTestSupport: Self { .product(name: "Test Primitives", package: "swift-test-primitives") }
}

let package = Package(
    name: "swift-iso-639",
    platforms: [
        .macOS(.v26),
        .iOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26)
    ],
    products: [
        .library(name: "ISO_639", targets: ["ISO_639"])
    ],
    dependencies: [
        .package(url: "https://github.com/swift-primitives/swift-standard-library-extensions.git", branch: "main"),
        //.package(url: "https://github.com/swift-primitives/swift-ascii-primitives.git", branch: "main")
    ],
    targets: [
        .target(
            name: "ISO_639",
            dependencies: [
                .standards,
                //.incits_4_1986
            ],
            resources: [
                .copy("Resources")
    ]
        ),
        .testTarget(
            name: "ISO_639 Tests",
            dependencies: [
                "ISO_639",
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableExperimentalFeature("SuppressedAssociatedTypes"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
