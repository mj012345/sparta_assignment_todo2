import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/data/model/todo.dart';
import 'package:to_do_app/ui/home/home_view_model.dart';
import 'package:to_do_app/ui/home/widgets/add_todo_sheet.dart';

class TodoList extends ConsumerWidget {
  final List<Todo> todos;

  const TodoList({required this.todos});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => AddTodoSheet(initialTodo: todo),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
              margin: EdgeInsets.only(
                bottom: index == todos.length - 1 ? 40 : 20,
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    // 체크박스
                    IconButton(
                      icon: Icon(
                        todo.isDone
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        size: 24,
                        color: todo.isDone ? Colors.green : Colors.grey,
                      ),
                      onPressed: () async {
                        await ref
                            .read(homeViewModelProvider.notifier)
                            .checkDone(todo.id);
                      },
                    ),
                    SizedBox(width: 10),

                    // 제목
                    Expanded(
                      child: Text(
                        todo.title,
                        style: TextStyle(
                          decoration: todo.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),

                    // 즐겨찾기
                    IconButton(
                      icon: Icon(
                        todo.favorite ? Icons.star : Icons.star_border,
                        size: 24,
                        color: todo.favorite ? Colors.amber : Colors.grey,
                      ),
                      onPressed: () async {
                        await ref
                            .read(homeViewModelProvider.notifier)
                            .checkFavorite(todo.id);
                      },
                    ),

                    // 삭제
                    IconButton(
                      icon: Icon(Icons.delete, size: 24, color: Colors.black),
                      onPressed: () async {
                        await ref
                            .read(homeViewModelProvider.notifier)
                            .deleteTodo(todo.id);
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
