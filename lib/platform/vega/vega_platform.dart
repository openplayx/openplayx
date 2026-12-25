import 'package:package_info_plus_platform_interface/package_info_data.dart';
import 'package:package_info_plus_platform_interface/package_info_platform_interface.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../core/app_platform.dart';

/// Replaces the Linux plugins that cannot work on Vega OS. Call it before
/// anything asks for a directory: the Linux path_provider loads GIO, and the
/// Vega linker ends an app that loads a library outside its public list.
void installVegaPlatform() {
  if (AppPlatform.operatingSystem != 'vega') return;
  PathProviderPlatform.instance = VegaPathProvider();
  PackageInfoPlatform.instance = VegaPackageInfo();
}

/// An app may write only below `/data`, which belongs to it alone.
class VegaPathProvider extends PathProviderPlatform {
  @override
  Future<String?> getApplicationSupportPath() async => '/data/support';

  @override
  Future<String?> getApplicationDocumentsPath() async => '/data/documents';

  @override
  Future<String?> getApplicationCachePath() async => '/data/cache';

  @override
  Future<String?> getTemporaryPath() async => '/tmp';

  @override
  Future<String?> getDownloadsPath() async => null;
}

/// The Linux plugin looks next to the executable, which is the system's here.
class VegaPackageInfo extends PackageInfoPlatform {
  static const _version = String.fromEnvironment('OPENPLAYX_VEGA_VERSION');

  @override
  Future<PackageInfoData> getAll({String? baseUrl}) async {
    final [version, ...build] = _version.split('+');
    return PackageInfoData(
      appName: 'OpenPlayX',
      packageName: 'com.openplayx.client',
      version: version,
      buildNumber: build.isEmpty ? '' : build.first,
      buildSignature: '',
    );
  }
}
