import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

import '../../../../_core/injection/injection_container.dart';
import '../../domain/stores/todo_list_store.dart';

part 'add_todo_widget.g.dart';

class AddTodoFormStore = _AddTodoFormStore with _$AddTodoFormStore;

abstract class _AddTodoFormStore with Store {
  @observable
  String description = '';

  @observable
  String? error;

  @action
  void validate() {
    if (description.isEmpty) {
      error = "A tarefa não pode ser vazia";
    }

    if (description.length < 4) {
      error = "Descrição da tarefa muito pequena";
    }

    error = null;
  }

  @action
  void clean() {
    description = '';
  }
}

class AddTodoWidget extends StatelessWidget {
  AddTodoWidget({super.key});

  final store = AddTodoFormStore();

  @override
  Widget build(BuildContext context) {
    final todoList = getIt<TodoListStore>();

    return Observer(
      builder: (_) {
        return Row(
          children: [
            Flexible(
              child: TextFormField(
                onChanged: (value) => store.description = value,
                onFieldSubmitted: (value) => onAddTask(todoList),
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Descreva a tarefa"),
                  errorText: store.error,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                onAddTask(todoList);
              },
              icon: Icon(Icons.send),
            ),
          ],
        );
      },
    );
  }

  void onAddTask(TodoListStore todoList) {
    todoList.addTask(store.description);
    store.clean();
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
