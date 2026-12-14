// swift-tools-version: 5.9
//
// SPM build: brings PreludeAuth and PreludeAuthSocial from apple-auth-sdk; CocoaPods
// uses the podspec. Keep the version equal to the podspec's (test/native_pins_test.dart).

import PackageDescription

let package = Package(
    name: "prelude_flutter_auth_sdk",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "prelude-flutter-auth-sdk",
            targets: ["prelude_flutter_auth_sdk"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/prelude-so/apple-auth-sdk", exact: "0.10.1"),
    ],
    targets: [
        .target(
            name: "prelude_flutter_auth_sdk",
            dependencies: [
                .product(name: "PreludeAuth", package: "apple-auth-sdk"),
                .product(name: "PreludeAuthSocial", package: "apple-auth-sdk"),
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        ),
    ]
)
