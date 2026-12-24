// swift-tools-version:5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BlueSeaMaxAdapter",
    defaultLocalization: "en",
    platforms: [.iOS(.v12)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "BlueSeaMaxAdapter",
            targets: ["BlueSeaMaxAdapterTarget"]
        ),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        .package(
            url: "https://github.com/blueseasx/BlueSeaSDK-Swift-Package.git",
            exact: "1.10.1"
        ),
        .package(
            url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", 
            from: "13.2.0"
        ),

    ],
    targets: [
            // This is a wrapper target to configure various settings required by main binary target.
            .target(
                name: "BlueSeaMaxAdapterTarget",
                dependencies: [
                    .target(name: "BlueSeaMaxAdapter"),
                    .product(name: "BlueSeaSDK", package: "BlueSeaSDK-Swift-Package"),
                    .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                ],
                path: "Sources"
            ),
            .binaryTarget(
                name: "BlueSeaMaxAdapter",
                url: "https://sdk.cdn.blueseasx.com/ios/V1.10.1/adapter-V1.10.1.0/BlueSeaMaxAdapter.xcframework.zip",
                checksum: "876a0444e72f86e693cb770fca7a544ef30600a92c2df009a65299768f88d454"
            ),
        ]
)
