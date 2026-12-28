let package = Package(
  name: "ConvivaAVFoundation",
  platforms: [
    .iOS(.v13),
    .tvOS(.v13)
  ],
  products: [
    .library(
      name: "ConvivaAVFoundation",
      targets: ["ConvivaAVFoundation", "ConvivaSDK"]
    )
  ],
  targets: [
    .binaryTarget(
      name: "ConvivaAVFoundation",
      url: "https://github.com/Conviva/ConvivaAVFoundation/raw/4.5.1/Framework/ConvivaAVFoundation.xcframework.zip",
      checksum: "18a2ba490d3e5626bee7b9928a03b549ae2160da9afd6230cbf6f49a8fc9af7a"),

      .binaryTarget(
        name: "ConvivaSDK",
        url: "https://github.com/Conviva/ConvivaSDK/raw/4.5.1/Framework/ConvivaSDK.xcframework.zip",
        checksum: "94213715251f248158618767a81f956ca3ccf9bf68ef95f3bc1b115680117421")
  ]
)
