// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Ansii",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "ansii", targets: ["ansii"])
    ],
    targets: [
        .executableTarget(
            name: "ansii",
            path: "src"
        )
    ]
)

