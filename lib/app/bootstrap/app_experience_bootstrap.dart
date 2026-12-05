import '../../platform/experience/device_experience.dart';
import '../../presentation/shared/adaptive/app_experience.dart';

Future<void> initializeAppExperience() async {
  AppExperience.configure(
    television: await const DeviceExperience().isTelevision(),
  );
}
