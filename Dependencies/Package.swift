// swift-tools-version: 5.9

import PackageDescription

// The AATKit version used by every sample app in this repository.
// To update AATKit, change this value and then run
// File > Packages > Resolve Package Versions in Xcode.
let aatkitVersion: Version = "3.18.0"

let package = Package(
    name: "Dependencies",
    platforms: [.iOS(.v13)],
    products: [
        // AATKit with the default set of ad networks. Used by all samples.
        .library(name: "SampleDependencies", targets: ["SampleDependencies"]),
        // The above plus the Google and SourcePoint CMP adapters. Used by the managed consent sample.
        .library(name: "ConsentSampleDependencies", targets: ["ConsentSampleDependencies"]),
    ],
    dependencies: [
        .package(url: "https://github.com/AddApptr/AATKit-Default.git", exact: aatkitVersion),
        .package(url: "https://github.com/AddApptr/AATKit-GoogleCMP.git", exact: aatkitVersion),
        .package(url: "https://github.com/AddApptr/AATKit-SourcePointCMP.git", exact: aatkitVersion),
    ],
    targets: [
        .target(
            name: "SampleDependencies",
            dependencies: [
                .product(name: "AATKit-Default", package: "AATKit-Default"),
            ]
        ),
        .target(
            name: "ConsentSampleDependencies",
            dependencies: [
                "SampleDependencies",
                .product(name: "AATKit-GoogleCMP", package: "AATKit-GoogleCMP"),
                .product(name: "AATKit-SourcePointCMP", package: "AATKit-SourcePointCMP"),
            ]
        ),
    ]
)
