import '../../../_core/services/local/i_storage_service.dart';

abstract class ISettingsRepository {
  IStorageService get storageService;

  Future<void> saveThemeMode(bool isDark);
  Future<bool> getThemeMode();
}
