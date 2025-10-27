abstract class IStorageService {
  Future<bool> getIsDarkMode();
  Future<void> setIsDarkMode(bool isDarkMode);
}
