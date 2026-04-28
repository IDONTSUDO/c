import 'package:shared_preferences/shared_preferences.dart';

class PayWallLocalStorageRepisotory {
  static SharedPreferences? _prefs;
  static const String _keyCounter = 'payment';
  PayWallLocalStorageRepisotory() {
    init();
  }
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> payment(bool value) async {
    await _prefs?.setBool(_keyCounter, value);
  }

  bool getPaymentStatus() {
    final payStatus = _prefs?.getBool(_keyCounter);
    if (payStatus == null) {
      return false;
    }
    return payStatus;
  }
}
