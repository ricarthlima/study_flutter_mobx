// ignore_for_file: unused_local_variable

import 'package:mobx/mobx.dart';
import 'package:uuid/uuid.dart';

import '../helpers/enum_visibility_filter.dart';
import '../repositories/i_todo_repository.dart';
import 'todo_store.dart';

part 'todo_list_store.g.dart';

class TodoListStore extends _TodoListStore with _$TodoListStore {
  TodoListStore({required super.todoRepository});
}

abstract class _TodoListStore with Store {
  final ITodoRepository todoRepository;

  late final List<ReactionDisposer> _disposers;

  _TodoListStore({required this.todoRepository}) {
    _disposers = [
      reaction((_) => listTodos.length, (_) => onSave()),
      reaction(
        (_) {
          for (TodoStore todo in listTodos) {
            var v_ = todo.description;
            var vv_ = todo.done;
          }
        },
        (_) => onSave(),
        delay: 500,
      ),
    ];
  }

  @observable
  ObservableList<TodoStore> listTodos = ObservableList<TodoStore>();

  @observable
  TodoStore? lastRemovedTodoStore;

  @observable
  VisibilityFilter filter = VisibilityFilter.all;

  @computed
  Iterable<TodoStore> get visibleTodos {
    switch (filter) {
      case VisibilityFilter.all:
        return listTodos;
      case VisibilityFilter.pending:
        return listTodos.where((e) => e.done == false);
      case VisibilityFilter.completed:
        return listTodos.where((e) => e.done == true);
    }
  }

  @action
  void setFilter(VisibilityFilter newFilter) {
    filter = newFilter;
  }

  @action
  void addTask(String description) {
    listTodos.add(
      TodoStore(
        id: Uuid().v1(),
        description: description,
        done: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );
  }

  @action
  void removeTask(TodoStore task) {
    lastRemovedTodoStore = task;
    listTodos.removeWhere((e) => e.id == task.id);
  }

  @action
  void cleanRemoved() {
    lastRemovedTodoStore = null;
  }

  @action
  Future<void> onLoad() async {
    listTodos = ObservableList.of(
      (await todoRepository.getListTodos()).map((todo) {
        return TodoStore.fromEntity(todo);
      }),
    );
  }

  @action
  Future<void> onSave() async {
    await todoRepository.saveListTodos(
      listTodos.map((todoStore) {
        return todoStore.toEntity();
      }).toList(),
    );
  }

  void dispose() {
    for (var disposer in _disposers) {
      disposer();
    }
  }
}
