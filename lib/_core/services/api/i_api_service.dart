import 'package:study_flutter_mobx/features/todolist/domain/entities/todo.dart';

abstract class IApiService {
  Future<void> saveListTodos(List<Todo> todos);
  Future<List<Todo>> getListTodos();
}
