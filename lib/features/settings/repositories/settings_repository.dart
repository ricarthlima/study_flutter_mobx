import '../../../_core/services/local/i_storage_service.dart';

import 'i_settings_repository.dart';

class SettingRepository implements ISettingsRepository {
  @override
  IStorageService storageService;

  SettingRepository({required this.storageService});

  @override
  Future<bool> getThemeMode() async {
    return await storageService.getIsDarkMode();
  }

  @override
  Future<void> saveThemeMode(bool isDark) async {
    await storageService.setIsDarkMode(isDark);
  }
}
