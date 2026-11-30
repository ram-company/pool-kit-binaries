// swift-tools-version: 6.2
// Generated with Xcode 27.2 Build version 27B52, swift-driver version: 1.168.6 Apple Swift version 6.4.2 (swiftlang-6.4.2.1.9 clang-2100.4.1.1), from commit 6c341aed9ddc619e4ce54320fa225dfa9c061fb3.

import PackageDescription

let package = Package(
    name: "PoolKit",
    platforms: [.macOS(.v26)],
    products: [
        .library(name: "IndexingPipelineKit", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "SearchEngineKit", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolSources", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFolderSource", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolSourcesTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPhotoLibraryInternals", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPhotoLibrary", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFaces", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFacesVision", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFacesCoreML", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFaceGrouping", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolFacesTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPeople", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPeopleFile", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPeopleTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolSearch", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolSearchScan", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolSearchTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolIndex", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolIndexSQLite", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolIndexPipeline", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolIndexTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolTextVision", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolDownloads", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolDownloadsURLSession", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolDownloadsTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolCategories", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolCategoriesHead", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolCategoriesTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPlaces", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPlacesGeoNames", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPlacesTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolModels", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolModelsSigLIP", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolModelsCoreML", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolModelsTesting", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolKit", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolPhotosSPI", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolVisionSPI", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
        .library(name: "PoolProcessSPI", targets: ["PoolKitBinary", "PoolKitLinks", "SearchEngineKit"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-async-algorithms", exact: "1.1.5"),
        .package(url: "https://github.com/apple/swift-collections", exact: "1.6.0"),
        .package(url: "https://github.com/groue/GRDB.swift", exact: "7.12.0"),
    ],
    targets: [
        .binaryTarget(name: "PoolKitBinary", url: "https://github.com/ram-company/pool-kit-binaries/releases/download/0.1.2/PoolKitBinary.xcframework.zip", checksum: "9eefead94d9e5c4a9b0c4fb98b568da89bcceceae726331cfecc2d702b7ec797"),
        .target(
            name: "PoolKitLinks",
            dependencies: [
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
                .product(name: "OrderedCollections", package: "swift-collections"),
                .product(name: "GRDB", package: "GRDB.swift"),
            ],
            linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("sqlite3")]
        ),
        .target(name: "SearchEngineKit", resources: [.copy("Resources/siglip2_export_manifest.json"), .copy("Resources/siglip2_tokenizer.model")]),
    ]
)
