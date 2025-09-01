import 'package:shared_preferences/shared_preferences.dart';

class OnboardingService {
  static late SharedPreferences prefs;

  static Future<void> initialize() async {
    prefs = await SharedPreferences.getInstance();
  }

  static bool isFirstLaunch() {
    return prefs.getBool('isFirstLaunch') ?? true;
  }

  static Future<void> setFirstLaunchDone() async {
    await prefs.setBool('isFirstLaunch', false);
  }

}
