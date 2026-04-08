import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/todo_item.dart';

class TodoListNotifier extends Notifier<List<TodoItem>> {
  @override
  List<TodoItem> build() {
    return const <TodoItem>[];
  }

  void addTodo(String title) {
    // Placeholder for next step: add feature implementation.
  }

  void removeTodo(String id) {
    // Placeholder for next step: delete feature implementation.
  }
}
