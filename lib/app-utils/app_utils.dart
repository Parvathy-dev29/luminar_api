import 'package:shared_preferences/shared_preferences.dart';

class AppUtils {
  static final SharedPreferencesAsync asyncprefs = SharedPreferencesAsync();
static  Future<void> storetoken(String token) async {
    await asyncprefs.setString('token', token);
  }

static  Future<String> gettoken() async {
    final String token = await asyncprefs.getString('token') ?? "";

    return token;
  }
}
