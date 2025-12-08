import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/data/model/todo.dart';
import 'package:to_do_app/ui/home/home_view_model.dart';

class AddTodoSheet extends ConsumerWidget {
  final Todo? initialTodo;

  const AddTodoSheet({super.key, this.initialTodo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController(
      text: initialTodo?.title ?? '',
    );
    final contentController = TextEditingController(
      text: initialTodo?.content ?? '',
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomInputField(hintText: '제목', controller: titleController),
            CustomInputField(hintText: '내용', controller: contentController),
            ElevatedButton(
              onPressed: () async {
                final title = titleController.text.trim();
                final content = contentController.text.trim();

                if (title.isNotEmpty) {
                  try {
                    if (initialTodo == null) {
                      await ref
                          .read(homeViewModelProvider.notifier)
                          .addTodo(title, content);
                    } else {
                      await ref
                          .read(homeViewModelProvider.notifier)
                          .updateTodo(
                            id: initialTodo!.id,
                            title: title,
                            content: content,
                          );
                    }

                    if (context.mounted) Navigator.pop(context);
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('저장 실패: $e')));
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 54),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(),
              ),
              child: Text(
                initialTodo == null ? '저장' : '수정',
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
  final TextEditingController controller;

  CustomInputField({required this.hintText, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
        ),
        style: TextStyle(color: Colors.black, fontSize: 16),
        maxLines: 1,
        keyboardType: TextInputType.text,
      ),
    );
  }
}
