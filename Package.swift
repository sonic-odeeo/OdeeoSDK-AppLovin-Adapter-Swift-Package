// swift-tools-version: 5.9
//
//  Package.swift
//  OdeeoAppLovinAdapter
//
//  Copyright © 2026 Odeeo. All rights reserved.
//

import PackageDescription

let package = Package(
    name: "OdeeoAppLovinAdapter",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "OdeeoAppLovinAdapter",
            targets: ["OdeeoAppLovinAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/sonic-odeeo/OdeeoSDK-Swift-Package.git", from: "3.13.0"),
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", from: "13.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "OdeeoAppLovinAdapter",
            url: "https://d2gr5do4v7ahfp.cloudfront.net/sdk/ios/OdeeoAppLovinAdapter-v1.4.0.zip",
            checksum: "099b9bb7260efbb738ba13ca7099f4b4ffe7f53fffe6dd2d7dcd840c1a397480"
        ),
        .target(
            name: "OdeeoAppLovinAdapterTarget",
            dependencies: [
                "OdeeoAppLovinAdapter",
                .product(name: "OdeeoSDK", package: "OdeeoSDK-Swift-Package"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package")
            ],
            path: "SPM/OdeeoAppLovinAdapterTarget"
        )
    ]
)
