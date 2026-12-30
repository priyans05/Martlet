// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "ViewModelKit",
    platforms: [.macOS(.v15), .iOS(.v18)],
    products: [
        .library(name: "ViewModelKit", targets: ["ViewModelKit"])
    ],
    targets: [
        .target(name: "ViewModelKit"),
        .testTarget(name: "ViewModelKitTests", dependencies: ["ViewModelKit"])
    ]
)
