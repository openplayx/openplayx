# The app resolves this plugin through tvos/Package.swift. This podspec only
# satisfies flutter-tvos's plugin layout check; the Podfile skips SwiftPM plugins.
Pod::Spec.new do |s|
  s.name             = 'in_app_purchase_storekit_tvos'
  s.version          = '0.4.17'
  s.summary          = 'tvOS build of in_app_purchase_storekit.'
  s.homepage         = 'https://github.com/openplayx/openplayx'
  s.license          = { :type => 'BSD', :file => '../LICENSE' }
  s.author           = { 'Flutter Dev Team' => 'flutter-dev@googlegroups.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Sources/**/*.{h,m,swift}'
  s.public_header_files = 'Sources/in_app_purchase_storekit_objc/include/**/*.h'
  s.platform         = :tvos, '17.0'
  s.swift_version    = '5.0'
  s.xcconfig         = { 'FRAMEWORK_SEARCH_PATHS' => '"${PODS_ROOT}/../Flutter"' }
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.resource_bundles = { 'in_app_purchase_storekit_privacy' => ['Sources/in_app_purchase_storekit_tvos/Resources/PrivacyInfo.xcprivacy'] }
end
