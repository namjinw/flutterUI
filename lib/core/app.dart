import 'package:shared_preferences/shared_preferences.dart';

class AppCore {
  static late DateTime start;
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    await getTime();
  }

  static Future<void> getTime() async {
    int? saveTime = prefs.getInt('time');

    if (saveTime == null) {
      start = DateTime.now();
      await prefs.setInt('time', start.millisecondsSinceEpoch);
      return;
    }

    start = DateTime.fromMillisecondsSinceEpoch(saveTime);
  }
}
