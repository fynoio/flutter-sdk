// swift-tools-version: 5.9
// Swift Package Manager support for the iOS side of the fyno_flutter plugin.
// Used by Flutter when SwiftPM is enabled (default from Flutter 3.44); otherwise
// Flutter falls back to ../fyno_flutter.podspec, which compiles the same sources.

import PackageDescription

let package = Package(
    name: "fyno_flutter",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        // Flutter requires the library name to be the plugin name with "_" replaced by "-".
        .library(name: "fyno-flutter", targets: ["fyno_flutter"])
    ],
    dependencies: [
        // 4.1.0 is the first release that exposes the `fyno_push_ios` module over SPM,
        // which the plugin imports so the same source builds with CocoaPods and SPM.
        .package(url: "https://github.com/fynoio/ios-sdk", from: "4.1.0")
    ],
    targets: [
        .target(
            name: "fyno_flutter",
            dependencies: [
                .product(name: "fyno", package: "ios-sdk")
            ]
        )
    ]
)
