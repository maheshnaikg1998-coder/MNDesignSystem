// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MNDesignSystem",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "MNDesignSystem",
            targets: ["MNDesignSystem"]
        )
    ],
    targets: [
        .target(
            name: "MNDesignSystem",
            path: "Sources/MNDesignSystem"
        ),
        .testTarget(
            name: "MNDesignSystemTests",
            dependencies: ["MNDesignSystem"],
            path: "Tests/MNDesignSystemTests"
        )
    ]
)
