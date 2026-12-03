import 'package:shared_preferences/shared_preferences.dart';

class ScannerLocalDataSource {
  static const String _triesKey = 'remaining_public_tries';

  Future<int> getRemainingTries() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_triesKey) ?? 3; // البداية بـ 3 محاولات افتراضياً
  }

  Future<void> saveRemainingTries(int tries) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_triesKey, tries);
  }
}