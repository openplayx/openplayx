# in_app_purchase_storekit_tvos

Native tvOS registration for `in_app_purchase_storekit` 0.4.17. The sources in
`tvos/Sources` are the package's shared Darwin sources, with these changes:

- `import Flutter` and the registrar messenger also apply to tvOS.
- StoreKit 2 offer-code redemption and subscription management return
  `storekit2_unsupported_platform` on tvOS (no App Store sheet exists there).
- StoreKit 2 purchases confirm in the Flutter view's window scene.
- iOS-only StoreKit 1 APIs (code redemption sheet, price consent, payment
  queue delegate) remain no-ops, as on macOS; the delegate property is iOS-only.
- StoreKit 2 promotional-offer signatures require tvOS 17.4, as on iOS.

The pigeon channel names are unchanged, so the Dart `in_app_purchase` API is
used as on iOS. Keep the version in step with `in_app_purchase_storekit` in
`pubspec.lock` and re-copy the sources when it changes.
