// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "noma-vision",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "noma-vision", type: .dynamic, targets: ["noma_vision"])
    ],
    targets: [
        .target(
            name: "noma_vision",
            path: "Sources/noma_vision",
            linkerSettings: [
                .linkedFramework("Vision"),
                .linkedFramework("CoreImage"),
                .linkedFramework("AppKit")
            ]
        ),
        .testTarget(
            name: "noma_vision_tests",
            dependencies: [],
            path: "Tests"
        )
    ]
)
