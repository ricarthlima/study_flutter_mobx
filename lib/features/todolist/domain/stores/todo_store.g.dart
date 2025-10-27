// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TodoStore on _TodoStore, Store {
  late final _$descriptionAtom = Atom(
    name: '_TodoStore.description',
    context: context,
  );

  @override
  String get description {
    _$descriptionAtom.reportRead();
    return super.description;
  }

  @override
  set description(String value) {
    _$descriptionAtom.reportWrite(value, super.description, () {
      super.description = value;
    });
  }

  late final _$doneAtom = Atom(name: '_TodoStore.done', context: context);

  @override
  bool get done {
    _$doneAtom.reportRead();
    return super.done;
  }

  @override
  set done(bool value) {
    _$doneAtom.reportWrite(value, super.done, () {
      super.done = value;
    });
  }

  late final _$createdAtAtom = Atom(
    name: '_TodoStore.createdAt',
    context: context,
  );

  @override
  DateTime get createdAt {
    _$createdAtAtom.reportRead();
    return super.createdAt;
  }

  @override
  set createdAt(DateTime value) {
    _$createdAtAtom.reportWrite(value, super.createdAt, () {
      super.createdAt = value;
    });
  }

  late final _$updatedAtAtom = Atom(
    name: '_TodoStore.updatedAt',
    context: context,
  );

  @override
  DateTime get updatedAt {
    _$updatedAtAtom.reportRead();
    return super.updatedAt;
  }

  @override
  set updatedAt(DateTime value) {
    _$updatedAtAtom.reportWrite(value, super.updatedAt, () {
      super.updatedAt = value;
    });
  }

  late final _$_TodoStoreActionController = ActionController(
    name: '_TodoStore',
    context: context,
  );

  @override
  void setDescription(String value) {
    final _$actionInfo = _$_TodoStoreActionController.startAction(
      name: '_TodoStore.setDescription',
    );
    try {
      return super.setDescription(value);
    } finally {
      _$_TodoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDone(bool value) {
    final _$actionInfo = _$_TodoStoreActionController.startAction(
      name: '_TodoStore.setDone',
    );
    try {
      return super.setDone(value);
    } finally {
      _$_TodoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleDone() {
    final _$actionInfo = _$_TodoStoreActionController.startAction(
      name: '_TodoStore.toggleDone',
    );
    try {
      return super.toggleDone();
    } finally {
      _$_TodoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCreatedAt(DateTime date) {
    final _$actionInfo = _$_TodoStoreActionController.startAction(
      name: '_TodoStore.setCreatedAt',
    );
    try {
      return super.setCreatedAt(date);
    } finally {
      _$_TodoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setUpdatedAt(DateTime date) {
    final _$actionInfo = _$_TodoStoreActionController.startAction(
      name: '_TodoStore.setUpdatedAt',
    );
    try {
      return super.setUpdatedAt(date);
    } finally {
      _$_TodoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
description: ${description},
done: ${done},
createdAt: ${createdAt},
updatedAt: ${updatedAt}
    ''';
  }
}
