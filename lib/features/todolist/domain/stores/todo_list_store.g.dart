// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_list_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TodoListStore on _TodoListStore, Store {
  Computed<Iterable<TodoStore>>? _$visibleTodosComputed;

  @override
  Iterable<TodoStore> get visibleTodos =>
      (_$visibleTodosComputed ??= Computed<Iterable<TodoStore>>(
        () => super.visibleTodos,
        name: '_TodoListStore.visibleTodos',
      )).value;

  late final _$listTodosAtom = Atom(
    name: '_TodoListStore.listTodos',
    context: context,
  );

  @override
  ObservableList<TodoStore> get listTodos {
    _$listTodosAtom.reportRead();
    return super.listTodos;
  }

  @override
  set listTodos(ObservableList<TodoStore> value) {
    _$listTodosAtom.reportWrite(value, super.listTodos, () {
      super.listTodos = value;
    });
  }

  late final _$lastRemovedTodoStoreAtom = Atom(
    name: '_TodoListStore.lastRemovedTodoStore',
    context: context,
  );

  @override
  TodoStore? get lastRemovedTodoStore {
    _$lastRemovedTodoStoreAtom.reportRead();
    return super.lastRemovedTodoStore;
  }

  @override
  set lastRemovedTodoStore(TodoStore? value) {
    _$lastRemovedTodoStoreAtom.reportWrite(
      value,
      super.lastRemovedTodoStore,
      () {
        super.lastRemovedTodoStore = value;
      },
    );
  }

  late final _$filterAtom = Atom(
    name: '_TodoListStore.filter',
    context: context,
  );

  @override
  VisibilityFilter get filter {
    _$filterAtom.reportRead();
    return super.filter;
  }

  @override
  set filter(VisibilityFilter value) {
    _$filterAtom.reportWrite(value, super.filter, () {
      super.filter = value;
    });
  }

  late final _$onLoadAsyncAction = AsyncAction(
    '_TodoListStore.onLoad',
    context: context,
  );

  @override
  Future<void> onLoad() {
    return _$onLoadAsyncAction.run(() => super.onLoad());
  }

  late final _$onSaveAsyncAction = AsyncAction(
    '_TodoListStore.onSave',
    context: context,
  );

  @override
  Future<void> onSave() {
    return _$onSaveAsyncAction.run(() => super.onSave());
  }

  late final _$_TodoListStoreActionController = ActionController(
    name: '_TodoListStore',
    context: context,
  );

  @override
  void setFilter(VisibilityFilter newFilter) {
    final _$actionInfo = _$_TodoListStoreActionController.startAction(
      name: '_TodoListStore.setFilter',
    );
    try {
      return super.setFilter(newFilter);
    } finally {
      _$_TodoListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addTask(String description) {
    final _$actionInfo = _$_TodoListStoreActionController.startAction(
      name: '_TodoListStore.addTask',
    );
    try {
      return super.addTask(description);
    } finally {
      _$_TodoListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeTask(TodoStore task) {
    final _$actionInfo = _$_TodoListStoreActionController.startAction(
      name: '_TodoListStore.removeTask',
    );
    try {
      return super.removeTask(task);
    } finally {
      _$_TodoListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void cleanRemoved() {
    final _$actionInfo = _$_TodoListStoreActionController.startAction(
      name: '_TodoListStore.cleanRemoved',
    );
    try {
      return super.cleanRemoved();
    } finally {
      _$_TodoListStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
listTodos: ${listTodos},
lastRemovedTodoStore: ${lastRemovedTodoStore},
filter: ${filter},
visibleTodos: ${visibleTodos}
    ''';
  }
}
