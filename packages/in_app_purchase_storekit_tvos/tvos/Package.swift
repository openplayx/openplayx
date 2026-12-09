// swift-tools-version: 5.9
// tvOS build of in_app_purchase_storekit 0.4.17's shared Darwin sources.
// Copyright 2013 The Flutter Authors. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.
import PackageDescription

let package = Package(
  name: "in_app_purchase_storekit_tvos",
  platforms: [
    .tvOS(.v17),
  ],
  products: [
    .library(name: "in-app-purchase-storekit-tvos", targets: ["in_app_purchase_storekit_tvos"]),
  ],
  dependencies: [
    // flutter-tvos generates FlutterFramework next to this package under the
    // app's ephemeral SwiftPM packages and stages Flutter.framework for it.
    .package(name: "FlutterFramework", path: "../FlutterFramework"),
  ],
  targets: [
    .target(
      name: "in_app_purchase_storekit_tvos",
      dependencies: [
        "in_app_purchase_storekit_objc",
        .product(name: "FlutterFramework", package: "FlutterFramework"),
      ],
      path: "Sources/in_app_purchase_storekit_tvos",
      resources: [
        .process("Resources/PrivacyInfo.xcprivacy"),
      ]
    ),
    .target(
      name: "in_app_purchase_storekit_objc",
      dependencies: [
        .product(name: "FlutterFramework", package: "FlutterFramework"),
      ],
      path: "Sources/in_app_purchase_storekit_objc",
      publicHeadersPath: "include/in_app_purchase_storekit_objc",
      cSettings: [
        .headerSearchPath("include/in_app_purchase_storekit_objc"),
      ]
    ),
  ]
)
