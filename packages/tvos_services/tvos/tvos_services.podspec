Pod::Spec.new do |s|
 s.name='tvos_services'
 s.version='0.0.1'
 s.summary='Native Apple TV services'
 s.homepage='https://github.com/openplayx/openplayx'
 s.author='OpenPlayX'
 s.license={:type=>'MIT'}
 s.source={:path=>'.'}
 s.source_files='Classes/**/*.swift'
 # Model weights are downloaded by the user; only licenses ship in the app.
 s.resource_bundles={'OpenPlayXLicenses'=>['Resources/Licenses']}
 s.platform=:tvos,'17.0'
 s.swift_version='5.0'
 s.frameworks='AuthenticationServices','AVKit','AVFoundation','BackgroundTasks'
 s.pod_target_xcconfig={'DEFINES_MODULE'=>'YES','FRAMEWORK_SEARCH_PATHS'=>'$(inherited) "${PODS_ROOT}/../Flutter"'}
end
