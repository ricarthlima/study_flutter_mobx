import 'package:mobx/mobx.dart';
import 'package:uuid/uuid.dart';

import '../entities/todo.dart';

part 'todo_store.g.dart';

class TodoStore extends _TodoStore with _$TodoStore {
  TodoStore({
    required super.id,
    required super.description,
    required super.done,
    required super.createdAt,
    required super.updatedAt,
  });

  factory TodoStore.fromEntity(Todo entity) {
    return TodoStore(
      id: entity.id,
      description: entity.description,
      done: entity.done,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // 2. Método de Instância para criar a Entity a partir da Store (para o Repositório salvar)
  Todo toEntity() {
    return Todo(
      id: id,
      description: description,
      done: done,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

abstract class _TodoStore with Store {
  String id = Uuid().v1();

  @observable
  String description = "";

  @observable
  bool done = false;

  @observable
  DateTime createdAt = DateTime.now();

  @observable
  DateTime updatedAt = DateTime.now();

  _TodoStore({
    required this.id,
    required this.description,
    required this.done,
    required this.createdAt,
    required this.updatedAt,
  });

  @action
  void setDescription(String value) {
    description = value;
  }

  @action
  void setDone(bool value) {
    done = value;
  }

  @action
  void toggleDone() {
    done = !done;
  }

  @action
  void setCreatedAt(DateTime date) {
    createdAt = date;
  }

  @action
  void setUpdatedAt(DateTime date) {
    updatedAt = date;
  }
}
