import 'package:shared_preferences/shared_preferences.dart';
import 'i_storage_service.dart';

class SharedPreferencesService implements IStorageService {
  static const _darkModeKey = "isDarkMode";

  @override
  Future<bool> getIsDarkMode() async {
    return (await SharedPreferences.getInstance()).getBool(_darkModeKey) ??
        false;
  }

  @override
  Future<void> setIsDarkMode(bool isDarkMode) async {
    (await SharedPreferences.getInstance()).setBool(_darkModeKey, isDarkMode);
  }
}
