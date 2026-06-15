import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String getUserName() {
    return _prefs.getString('userName') ?? 'Студент';
  }

  Future<void> saveUserName(String name) async {
    await _prefs.setString('userName', name);
  }

  String getAvatarPath() {
    return _prefs.getString('avatarPath') ?? '';
  }

  Future<void> saveAvatarPath(String path) async {
    await _prefs.setString('avatarPath', path);
  }

  Future<void> clear() async {
    await _prefs.clear();
  }
}