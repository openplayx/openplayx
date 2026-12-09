/// tvOS native side of `in_app_purchase_storekit`.
///
/// Dart code keeps using `in_app_purchase`: flutter-tvos reports
/// [TargetPlatform.iOS], so `InAppPurchase.instance` selects the StoreKit
/// platform, whose Pigeon channels this package's native plugin serves.
class InAppPurchaseStorekitTvos {
  static void registerWith() {}
}
