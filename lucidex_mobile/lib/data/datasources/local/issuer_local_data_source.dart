import 'package:shared_preferences/shared_preferences.dart';

class IssuerLocalDataSource {
  final SharedPreferences sharedPreferences;

  IssuerLocalDataSource(this.sharedPreferences);

  static const String _pendingIssuerKey = "pending_issuer";

  Future<void> savePendingRegistration(String jsonData) async {
    await sharedPreferences.setString(_pendingIssuerKey, jsonData);
  }

  Future<String?> getPendingRegistration() async {
    return sharedPreferences.getString(_pendingIssuerKey);
  }

  Future<void> clearPendingRegistration() async {
    await sharedPreferences.remove(_pendingIssuerKey);
  }
}
