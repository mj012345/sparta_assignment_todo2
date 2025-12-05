import 'package:flutter/material.dart';
import 'package:to_do_app/ui/home/widgets/add_todo_sheet.dart';
import 'package:to_do_app/ui/home/widgets/no_todo.dart';
import 'package:to_do_app/ui/home/widgets/todo_list.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        title: Text("스파르타's Task"),
        backgroundColor: Colors.grey.shade200,
      ),
      body: TodoList(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        shape: CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 24, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true, // 키보드 올라오면 같이 올라감
            builder: (_) => AddTodoSheet(),
          );
        },
      ),
    );
  }
}


// Future<void> onSave() async {
//   // ## 유효성 체크
//   Navigator.pop(context, data);
// }

