import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Initialises the timezone database in the browser.
Future<void> initialiseTimeZones() async {
  tz_data.initializeTimeZones();
  try {
    tz.setLocalLocation(tz.getLocation(DateTime.now().timeZoneName));
  } on Object {
    tz.setLocalLocation(tz.UTC);
  }
}
