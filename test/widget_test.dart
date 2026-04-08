import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/app/todo_app.dart';

void main() {
  testWidgets('shows app title', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    expect(find.text('To Do App'), findsOneWidget);
    expect(find.text('No to-dos yet. Tap + to add your first task.'), findsOneWidget);
  });
}
