// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "VideoCamera",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "VideoCamera",
            targets: ["VideoCamera"]),
    ],
    dependencies: [
        .package(url: "https://github.com/shakurocom/CommonTypes.git", from: "1.9.6"),
        .package(url: "https://github.com/shakurocom/BroadcastAsyncStream.git", from: "1.0.2")
    ],
    targets: [
        .target(
            name: "VideoCamera",
            dependencies: [
                .product(name: "CommonTypes", package: "CommonTypes"),
                .product(name: "BroadcastAsyncStream", package: "BroadcastAsyncStream")
            ],
            path: "Source",
            resources: [
                .process("test_image.jpg")
            ],
            swiftSettings: [
                .enableExperimentalFeature("StrictConcurrency")
            ]),
    ]
)
