import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'todo_list_notifier.dart';
import '../domain/todo_item.dart';

final todoListProvider =
    NotifierProvider<TodoListNotifier, List<TodoItem>>(TodoListNotifier.new);
