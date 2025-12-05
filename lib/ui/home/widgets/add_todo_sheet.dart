import 'package:flutter/material.dart';

class AddTodoSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom, // 키보드 높이만큼 이동
      ),
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomInputField(hintText: '제목'),
            CustomInputField(hintText: '내용'),
            ElevatedButton(
              onPressed: () {
                print('저장 누름');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 54),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(),
              ),
              child: Text(
                '저장',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class CustomInputField extends StatelessWidget {
  final String hintText;

  CustomInputField({required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
        ),
        style: TextStyle(color: Colors.black, fontSize: 16),
        maxLines: 1,
        keyboardType: TextInputType.text,
        // onSubmitted: (value) => saveTodo(),
      ),
    );
  }
}
