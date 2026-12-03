// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription


let package = Package(
    name: "OpenTokClientSDKVideo",
    platforms: [.iOS(.v17)],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "OpenTokClientSDKVideo",
            targets: ["OpenTok", "OpenTokClientSDKVideo"]),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
    ],
    targets: [
        .binaryTarget(name: "OpenTok",
                url: "https://s3.us-east-1.amazonaws.com/artifact.tokbox.com/rel/otkit-ios-sdk-xcframework/OpenTok-iOS-2.35.2.zip",
                checksum: "43cd753f81541693684d769825b285640ace1be92d63b5f2f564c5d6576933c6"),
        .target(name: "OpenTokClientSDKVideo",
                path: "Sources",
                resources: [
                    .process("OpenTokClientSDKVideo/Resources/selfie_segmentation.tflite"),
                    .copy("OpenTokClientSDKVideo/Resources/PrivacyInfo.xcprivacy")
                ],
                linkerSettings: [
                    .linkedFramework("Network"),
                    .linkedFramework("VideoToolbox"),
                    .linkedFramework("Accelerate"),
                    .linkedLibrary("c++")
                ]),
        .testTarget(name: "OpenTokClientSDKVideoTests",
                    dependencies: ["OpenTokClientSDKVideo"])
    ]
)