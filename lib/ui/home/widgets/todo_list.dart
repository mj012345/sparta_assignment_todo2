import 'package:flutter/material.dart';
import 'package:to_do_app/data/model/todo.dart';

final dummyTodos = [
  Todo(title: '111', content: '222내용', isDone: true, favorite: true),
  Todo(title: '과제 완료', content: 'Firebase 연동', isDone: true, favorite: true),
  Todo(title: '운동하기', content: '30분 달리기', isDone: true, favorite: true),
];

class TodoList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.builder(
        itemCount: dummyTodos.length,
        itemBuilder: (context, index) {
          final todo = dummyTodos[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.only(
              bottom: index == dummyTodos.length - 1 ? 40 : 20,
            ),
            child: Column(
              children: [
                Container(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Icon(Icons.circle, size: 24, color: Colors.white),
                        SizedBox(width: 10),
                        Text(todo.title),
                        Spacer(),
                        Icon(Icons.star, size: 24, color: Colors.white),
                        Icon(Icons.delete, size: 24, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
