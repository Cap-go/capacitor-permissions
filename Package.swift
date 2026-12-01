// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorPermissions",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorPermissions",
            targets: ["PermissionsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "PermissionsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/PermissionsPlugin",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("Photos"),
                .linkedFramework("Contacts"),
                .linkedFramework("EventKit"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreBluetooth"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("UserNotifications"),
                .linkedFramework("Speech"),
                .linkedFramework("AppTrackingTransparency")
            ]),
        .testTarget(
            name: "PermissionsPluginTests",
            dependencies: ["PermissionsPlugin"],
            path: "ios/Tests/PermissionsPluginTests")
    ]
)
