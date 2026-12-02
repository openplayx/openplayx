import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

/// Keeps platform-backed tests inside their own disposable directory.
class TempPaths extends PathProviderPlatform {
  TempPaths(this.path);
  final String path;
  @override
  Future<String> getApplicationSupportPath() async => path;
  @override
  Future<String> getApplicationCachePath() async => path;
  @override
  Future<String> getTemporaryPath() async => path;
}
