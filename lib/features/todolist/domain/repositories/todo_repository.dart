import '../entities/todo.dart';

import '../../../../_core/services/api/i_api_service.dart';
import 'i_todo_repository.dart';

class TodoRepository implements ITodoRepository {
  IApiService apiService;

  TodoRepository(this.apiService);

  @override
  Future<List<Todo>> getListTodos() async {
    return await apiService.getListTodos();
  }

  @override
  Future<void> saveListTodos(List<Todo> todos) async {
    await apiService.saveListTodos(todos);
  }
}
// .map((todo) => TodoWrapper.entityToStore(todo)).toList();
// .map((todoStore) => TodoWrapper.storeToEntity(todoStore)).toList(),