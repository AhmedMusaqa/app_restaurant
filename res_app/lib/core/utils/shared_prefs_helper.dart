import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static late SharedPreferences _prefs;

  // تهيئة المكتبة عند بداية تشغيل التطبيق
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // حفظ التوكن
  static Future<void> saveToken(String token) async {
    await _prefs.setString('auth_token', token);
  }

  // حفظ بيانات المستخدم
  static Future<void> saveUser(String userJson) async {
    await _prefs.setString('user_data', userJson);
    await _prefs.setBool('is_logged_in', true);
  }

  static String? getToken() => _prefs.getString('auth_token');
  static bool isLoggedIn() => _prefs.getBool('is_logged_in') ?? false;

  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}