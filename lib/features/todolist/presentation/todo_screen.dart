import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

import '../../../_core/injection/injection_container.dart';
import '../../settings/domain/theme_store.dart';
import '../domain/helpers/enum_visibility_filter.dart';
import '../domain/stores/todo_list_store.dart';
import '../domain/stores/todo_store.dart';
import 'widgets/add_todo_widget.dart';
import 'widgets/todo_widget.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todoList = getIt<TodoListStore>();
    final themeStore = getIt<ThemeStore>();

    return ReactionBuilder(
      builder: (_) => reaction((_) => todoList.lastRemovedTodoStore, (
        TodoStore? todoStore,
      ) {
        if (todoStore != null) {
          TodoStore todoRemoved = todoList.lastRemovedTodoStore!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("${todoRemoved.description} removido."),
              duration: Duration(seconds: 1),
            ),
          );
          todoList.cleanRemoved();
        }
      }),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Text(
            "Uma simples lista de tarefas",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            Observer(
              builder: (_) => Switch(
                value: themeStore.isDarkTheme,
                thumbIcon: WidgetStateProperty.resolveWith((states) {
                  if (!states.contains(WidgetState.selected)) {
                    return Icon(Icons.sunny);
                  }
                  return Icon(Icons.nightlight);
                }),
                onChanged: (value) {
                  themeStore.toggleDarkTheme();
                },
              ),
            ),
            SizedBox(width: 16),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                DropdownMenu(
                  initialSelection: VisibilityFilter.all,
                  label: Text("Visualização"),
                  expandedInsets: EdgeInsets.zero,
                  dropdownMenuEntries: VisibilityFilter.values.map((e) {
                    return DropdownMenuEntry(
                      value: e,
                      label: switch (e) {
                        VisibilityFilter.all => "Todas as tarefas",
                        VisibilityFilter.pending => "Pendentes",
                        VisibilityFilter.completed => "Completas",
                      },
                    );
                  }).toList(),
                  onSelected: (value) {
                    if (value != null) {
                      todoList.filter = value;
                    }
                  },
                ),
                Expanded(
                  child: Observer(
                    builder: (_) {
                      final visibleTodos = todoList.visibleTodos.toList();
                      return ListView.builder(
                        itemCount: visibleTodos.length,
                        itemBuilder: (context, index) {
                          return TodoWidget(todo: visibleTodos[index]);
                        },
                      );
                    },
                  ),
                ),
                AddTodoWidget(),
                Text(
                  "Feito com 🩵 e Flutter por Ricarth Lima, para estudar MobX.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 8),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
