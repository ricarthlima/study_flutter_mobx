import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';

import '../../../../_core/injection/injection_container.dart';
import '../../domain/stores/todo_list_store.dart';
import '../../domain/stores/todo_store.dart';

class TodoWidget extends StatelessWidget {
  final TodoStore todo;
  const TodoWidget({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        return Dismissible(
          key: ValueKey(todo.id),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: EdgeInsets.only(right: 24),
            child: Icon(Icons.delete, color: Colors.white),
          ),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) => getIt<TodoListStore>().removeTask(todo),
          child: CheckboxListTile(
            value: todo.done,
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(todo.description),
            subtitle: Text(
              DateFormat('HH:mm - dd/MM/yyyy').format(todo.createdAt),
            ),
            secondary: IconButton(
              onPressed: () {
                getIt<TodoListStore>().removeTask(todo);
              },
              icon: Icon(Icons.delete, color: Colors.red),
            ),
            onChanged: (value) {
              todo.toggleDone();
            },
          ),
        );
      },
    );
  }
}
