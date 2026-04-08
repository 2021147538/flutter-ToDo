import 'package:flutter/material.dart';

import '../../domain/todo_item.dart';
import 'todo_tile.dart';

class TodoListView extends StatelessWidget {
  const TodoListView({
    super.key,
    required this.items,
    required this.onDelete,
  });

  final List<TodoItem> items;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return TodoTile(
          item: item,
          onDelete: () => onDelete(item.id),
        );
      },
    );
  }
}
