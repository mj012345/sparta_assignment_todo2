import 'package:flutter/material.dart';

class NoToDo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
