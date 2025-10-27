import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/todolist/domain/entities/todo.dart';
import 'i_api_service.dart';

class SharedApiService implements IApiService {
  static const _listTodosKey = "listTodos";

  @override
  Future<List<Todo>> getListTodos() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? result = prefs.getStringList(_listTodosKey);

    if (result != null) {
      return result.map((e) => Todo.fromJson(json.decode(e))).toList();
    }

    return [];
  }

  @override
  Future<void> saveListTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _listTodosKey,
      todos.map((e) => json.encode(e.toJson())).toList(),
    );
  }
}
