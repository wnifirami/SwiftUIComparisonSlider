// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftUIComparisonSlider",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "ComparisonSlider", targets: ["ComparisonSlider"]),
    ],
    targets: [
        .target(
            name: "ComparisonSlider",
            path: "Sources/ComparisonSlider"
        ),
        .testTarget(
            name: "ComparisonSliderTests",
            dependencies: ["ComparisonSlider"],
            path: "Tests/ComparisonSliderTests"
        ),
    ]
)
