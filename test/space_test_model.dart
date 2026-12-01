import 'package:flutter_test/flutter_test.dart';
import 'package:openplayx/capabilities/space/space_model.dart';
import 'package:openplayx/data/sync/sync_service.dart';

/// Keeps transport fixtures out of widget constructors while retaining explicit
/// service ownership and detaching the model before the fixture is closed.
SpaceModel spaceTestModel(AccountSyncService service) {
  final model = SpaceModel(service);
  addTearDown(model.dispose);
  return model;
}
