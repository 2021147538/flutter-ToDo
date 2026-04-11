import 'package:flutter/material.dart';

import '../../domain/todo_item.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.item,
    required this.onDelete,
  });

  final TodoItem item;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(item.title),
        trailing: IconButton(
          onPressed: onDelete,
          tooltip: 'Delete to-do',
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }
}
