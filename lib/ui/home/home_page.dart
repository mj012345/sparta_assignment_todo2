import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        title: Text("스파르타's Task"),
        backgroundColor: Colors.grey.shade200,
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.all(20),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(Icons.note_add_rounded, size: 70, color: Colors.amber),
            Text(
              '아직 할 일이 없음',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              "할 일을 추가하고 스타르타's Task에서\n할 일을 추적하세요",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        shape: CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 24, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                height: 200,
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: '제목',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      maxLines: 1,
                      autofocus: true,
                      keyboardType: TextInputType.text,
                      // onSubmitted: (value) => saveTodo(),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: '내용',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      maxLines: 1,
                      autofocus: true,
                      keyboardType: TextInputType.text,
                      // onSubmitted: (value) => saveTodo(),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
