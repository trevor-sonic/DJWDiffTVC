// swift-tools-version:5.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DJWDiffTVC",
    
    platforms: [
        .iOS(.v10),
        .macOS(.v10_12),
        .tvOS(.v10)
    ],
    
    products: [
        .library(
            name: "DJWDiffTVC",
            targets: ["DJWDiffTVC"]),
        
    ],
    dependencies: [
        ///public
        .package(url: "https://github.com/onmyway133/DeepDiff.git", .upToNextMajor(from: "2.3.0")),
        //.package(url: "https://github.com/SnapKit/SnapKit.git", from: "5.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages which this package depends on.
        .target(
            name: "DJWDiffTVC",
            dependencies: [
                "DeepDiff",
        ]),
        .testTarget(
            name: "DJWDiffTVCTests",
            dependencies: ["DJWDiffTVC"]),
    ]
)
