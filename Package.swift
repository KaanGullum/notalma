// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NotAlmaUygulamasi",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .executable(
            name: "NotAlmaUygulamasi",
            targets: ["NotAlmaUygulamasi"]
        )
    ],
    targets: [
        .executableTarget(
            name: "NotAlmaUygulamasi",
            path: "NotAlmaUygulamasi/NotAlmaUygulamasi"
        )
    ]
)
