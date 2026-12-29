import 'package:shared_preferences/shared_preferences.dart';

class SessionStorage {
  SessionStorage(this._prefs);
  final SharedPreferences _prefs;

  static const _tokenKey = 'token';
  static const _nameKey = 'name';

  String? readToken() => _prefs.getString(_tokenKey);
  String? readName() => _prefs.getString(_nameKey);

  Future<void> save({required String token, required String name}) async {
    await _prefs.setString(_tokenKey, token);
    await _prefs.setString(_nameKey, name);
  }

  Future<void> clear() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_nameKey);
  }
}
