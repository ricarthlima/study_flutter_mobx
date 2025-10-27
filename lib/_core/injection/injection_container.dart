import 'package:get_it/get_it.dart';
import 'package:study_flutter_mobx/features/settings/repositories/i_settings_repository.dart';
import '../services/local/i_storage_service.dart';
import '../services/local/shared_preferences_service.dart';
import '../../features/settings/domain/theme_store.dart';
import '../../features/settings/repositories/settings_repository.dart';

import '../../features/todolist/domain/repositories/i_todo_repository.dart';
import '../../features/todolist/domain/repositories/todo_repository.dart';
import '../../features/todolist/domain/stores/todo_list_store.dart';
import '../services/api/i_api_service.dart';
import '../services/api/shared_api_service.dart';

GetIt getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerLazySingleton<IApiService>(() => SharedApiService());

  getIt.registerLazySingleton<ITodoRepository>(
    () => TodoRepository(getIt<IApiService>()),
  );

  getIt.registerSingleton<TodoListStore>(
    TodoListStore(todoRepository: getIt<ITodoRepository>()),
  );

  getIt.registerLazySingleton<IStorageService>(
    () => SharedPreferencesService(),
  );

  getIt.registerLazySingleton<ISettingsRepository>(
    () => SettingRepository(storageService: getIt<IStorageService>()),
  );

  getIt.registerSingleton<ThemeStore>(ThemeStore(getIt<ISettingsRepository>()));
}
