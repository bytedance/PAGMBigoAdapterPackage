// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMBigoAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMBigoAdapter", targets: ["PAGMBigoAdapterStandard"]),
        .library(name: "PAGMBigoAdapterCustom", targets: ["PAGMBigoAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/bigo-ads/BigoADS-Swift-Package.git", .exact("6.2.0")),
    ],
    targets: [
        .binaryTarget(name: "PAGMBigoAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMBigoAdapter/6.2.0.0/revisions/cb32fe4556c8d8680e73a4d89285006cc4de795d06b97cae7265e7845ea3ab8d/normalized/9d4ac6b78a7566e5e94bd9499836dfc3f98b34e4834a9491134db52f8c9280a9/PAGMBigoAdapter.xcframework.zip", checksum: "cb32fe4556c8d8680e73a4d89285006cc4de795d06b97cae7265e7845ea3ab8d"),
        .target(
            name: "PAGMBigoAdapterStandard",
            dependencies: [
                .target(name: "PAGMBigoAdapter"),
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ]),
    ]
)
