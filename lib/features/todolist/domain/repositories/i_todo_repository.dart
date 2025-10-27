import '../entities/todo.dart';

abstract class ITodoRepository {
  Future<void> saveListTodos(List<Todo> todos);
  Future<List<Todo>> getListTodos();
}
