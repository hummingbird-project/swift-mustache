// swift-tools-version:6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "swift-mustache",
    platforms: [.macOS(.v10_15), .iOS(.v13), .tvOS(.v13), .watchOS(.v6)],
    products: [
        .library(name: "Mustache", targets: ["Mustache"])
    ],
    dependencies: [],
    targets: [
        .target(name: "Mustache", dependencies: []),
        .testTarget(name: "MustacheTests", dependencies: ["Mustache"]),
    ]
)

if Context.environment["ENABLE_HB_BENCHMARKS"] != nil {
    package.dependencies.append(
        .package(url: "https://github.com/ordo-one/benchmark", from: "1.43.0")
    )
    package.targets.append(
        .executableTarget(
            name: "MustacheBenchmarks",
            dependencies: [
                "Mustache",
                .product(name: "Benchmark", package: "benchmark"),
            ],
            path: "Benchmarks/MustacheBenchmarks",
            plugins: [
                .plugin(name: "BenchmarkPlugin", package: "benchmark")
            ]
        )
    )
    package.platforms = [.macOS(.v15), .iOS(.v18), .macCatalyst(.v18), .tvOS(.v18), .visionOS(.v1)]
}
