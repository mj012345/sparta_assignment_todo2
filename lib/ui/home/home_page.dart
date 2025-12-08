import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/ui/home/home_view_model.dart';
import 'package:to_do_app/ui/home/widgets/add_todo_sheet.dart';
import 'package:to_do_app/ui/home/widgets/no_todo.dart';
import 'package:to_do_app/ui/home/widgets/todo_list.dart';

class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(homeViewModelProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        title: Text("스파르타's Task"),
        backgroundColor: Colors.grey.shade200,
      ),
      body: todosAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, __) => Center(child: Text('불러오기 실패: $e')),
        data: (todos) => todos.isEmpty ? NoToDo() : TodoList(todos: todos),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        shape: CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 24, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => AddTodoSheet(),
          );
        },
      ),
    );
  }
}
