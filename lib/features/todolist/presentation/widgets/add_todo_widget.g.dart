// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_todo_widget.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AddTodoFormStore on _AddTodoFormStore, Store {
  late final _$descriptionAtom = Atom(
    name: '_AddTodoFormStore.description',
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

  late final _$errorAtom = Atom(
    name: '_AddTodoFormStore.error',
    context: context,
  );

  @override
  String? get error {
    _$errorAtom.reportRead();
    return super.error;
  }

  @override
  set error(String? value) {
    _$errorAtom.reportWrite(value, super.error, () {
      super.error = value;
    });
  }

  late final _$_AddTodoFormStoreActionController = ActionController(
    name: '_AddTodoFormStore',
    context: context,
  );

  @override
  void validate() {
    final _$actionInfo = _$_AddTodoFormStoreActionController.startAction(
      name: '_AddTodoFormStore.validate',
    );
    try {
      return super.validate();
    } finally {
      _$_AddTodoFormStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clean() {
    final _$actionInfo = _$_AddTodoFormStoreActionController.startAction(
      name: '_AddTodoFormStore.clean',
    );
    try {
      return super.clean();
    } finally {
      _$_AddTodoFormStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
description: ${description},
error: ${error}
    ''';
  }
}
