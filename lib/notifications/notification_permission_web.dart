import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Initialises the timezone database in the browser using the JS-reported
/// zone name, falling back to UTC.
Future<void> initialiseTimeZones() async {
  tz_data.initializeTimeZones();
  try {
    tz.setLocalLocation(tz.getLocation(DateTime.now().timeZoneName));
  } on Object {
    tz.setLocalLocation(tz.UTC);
  }
}

/// No-op permission helper kept for API parity with the native build.
class NotificationPermission {
  NotificationPermission(Object plugin);

  Future<bool> isGranted() async => true;

  Future<bool> request() async => true;
}
