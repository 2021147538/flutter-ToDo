import 'package:flutter/material.dart';

class EmptyTodoView extends StatelessWidget {
  const EmptyTodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'No to-dos yet. Tap + to add your first task.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
