import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/data/model/todo.dart';

final homeViewModelProvider = NotifierProvider<HomeViewModel, List<Todo>>(() {
  return HomeViewModel();
});

class HomeViewModel extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [
      Todo(id: '1', title: '플러터 공부', content: 'MVVM 패턴'),
      Todo(id: '2', title: '과제 완료', content: 'Firebase 연동'),
    ];
  }

  void addTodo(String title, String content) {
    final newTodo = Todo(
      id: DateTime.now().toString(),
      title: title,
      content: content,
    );
    state = [...state, newTodo];
  }

  void deleteTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  void checkDone(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(isDone: !todo.isDone);
      }
      return todo;
    }).toList();
  }

  void checkFavorite(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(favorite: !todo.favorite);
      }
      return todo;
    }).toList();
  }
}
