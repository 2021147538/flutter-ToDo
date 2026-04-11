import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/todo_providers.dart';
import '../widgets/todo_input_dialog.dart';
import '../widgets/todo_list_view.dart';

class TodoHomeScreen extends ConsumerWidget {
  const TodoHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoListProvider);
    final todoActions = ref.read(todoListProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('To Do App'),
      ),
      body: TodoListView(
        items: todos,
        onDelete: todoActions.removeTodo,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showInputDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showInputDialog(BuildContext context, WidgetRef ref) async {
    final title = await showDialog<String>(
      context: context,
      builder: (context) => const TodoInputDialog(),
    );

    if (!context.mounted || title == null) {
      return;
    }

    ref.read(todoListProvider.notifier).addTodo(title);
  }
}
