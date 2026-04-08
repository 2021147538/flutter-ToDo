import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/todo_providers.dart';
import '../widgets/empty_todo_view.dart';
import '../widgets/todo_input_dialog.dart';
import '../widgets/todo_list_view.dart';

class TodoHomeScreen extends ConsumerWidget {
  const TodoHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('To Do App'),
      ),
      body: todos.isEmpty
          ? const EmptyTodoView()
          : TodoListView(
              items: todos,
              onDelete: (id) => ref.read(todoListProvider.notifier).removeTodo(id),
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

    if (title == null || title.trim().isEmpty || !context.mounted) {
      return;
    }

    ref.read(todoListProvider.notifier).addTodo(title.trim());

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add feature will be completed next step.')),
    );
  }
}
