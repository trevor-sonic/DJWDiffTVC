// swift-tools-version:5.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DJWDiffTVC",
    
    platforms: [
        .iOS(.v13),
        .macOS(.v10_12),
        .tvOS(.v10)
    ],
    
    products: [
        .library(
            name: "DJWDiffTVC",
            targets: ["DJWDiffTVC"]),
        
    ],
    dependencies: [
        /// private local
        .package(url: "https://github.com/trevor-sonic/DJWUIExtensions.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWVTExtensions.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWCommon.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWUIBuilder.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWBaseVC.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWBindableVar.git", from: "1.1.0"),
        .package(url: "https://github.com/trevor-sonic/DJWCoordinator.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWKeyboardTools.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWFlexAlert.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWBuilderNS.git", from: "1.0.0"),
        .package(url: "https://github.com/trevor-sonic/DJWHorizontalAutoComplete.git", from: "1.0.0"),
 
        ///public
        .package(url: "https://github.com/onmyway133/DeepDiff.git", .upToNextMajor(from: "2.3.0")),
        
        //.package(url: "https://github.com/ra1028/DifferenceKit.git", .upToNextMajor(from: "1.1.5")),
        
        
        //.package(url: "https://github.com/SnapKit/SnapKit.git", from: "5.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages which this package depends on.
        .target(
            name: "DJWDiffTVC",
            dependencies: [
                
                ///private
                "DJWUIExtensions",
                "DJWVTExtensions",
                "DJWCommon",
                "DJWUIBuilder",
                "DJWBaseVC",
                "DJWBindableVar",
                "DJWCoordinator",
                "DJWKeyboardTools",
                "DJWFlexAlert",
                "DJWBuilderNS",
                "DJWHorizontalAutoComplete",
    
                
                ///public
                "DeepDiff",
               // "DifferenceKit",
        ]),
        .testTarget(
            name: "DJWDiffTVCTests",
            dependencies: ["DJWDiffTVC"]),
    ]
)
