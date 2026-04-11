import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/todo_item.dart';

class TodoListNotifier extends Notifier<List<TodoItem>> {
  @override
  List<TodoItem> build() {
    return const <TodoItem>[];
  }

  void addTodo(String title) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return;
    }

    final todo = TodoItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
    );

    state = [...state, todo];
  }

  void removeTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }
}
