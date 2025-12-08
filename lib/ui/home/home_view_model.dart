import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_app/data/model/todo.dart';
import 'package:to_do_app/data/repository/todo_repository.dart';

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return TodoRepository();
});

final homeViewModelProvider = AsyncNotifierProvider<HomeViewModel, List<Todo>>(
  HomeViewModel.new,
);

class HomeViewModel extends AsyncNotifier<List<Todo>> {
  late final TodoRepository _repository;

  @override
  Future<List<Todo>> build() async {
    _repository = ref.read(todoRepositoryProvider);
    return _repository.getTodos();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repository.getTodos());
  }

  Future<void> addTodo(String title, String content) async {
    final previous = state.value ?? [];
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final newTodo = await _repository.addTodo(title: title, content: content);
      return [newTodo, ...previous];
    });
  }

  Future<void> deleteTodo(String id) async {
    final previous = state.value ?? [];
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.deleteTodo(id);
      return previous.where((todo) => todo.id != id).toList();
    });
  }

  Future<void> checkDone(String id) async {
    final previous = state.value ?? [];
    final target = previous.firstWhere((todo) => todo.id == id);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.toggleDone(id, target.isDone);
      return previous
          .map(
            (todo) =>
                todo.id == id ? todo.copyWith(isDone: !todo.isDone) : todo,
          )
          .toList();
    });
  }

  Future<void> checkFavorite(String id) async {
    final previous = state.value ?? [];
    final target = previous.firstWhere((todo) => todo.id == id);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.toggleFavorite(id, target.favorite);
      return previous
          .map(
            (todo) =>
                todo.id == id ? todo.copyWith(favorite: !todo.favorite) : todo,
          )
          .toList();
    });
  }

  Future<void> updateTodo({
    required String id,
    required String title,
    required String content,
  }) async {
    final previous = state.value ?? [];
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _repository.updateTodo(id: id, title: title, content: content);
      return previous
          .map(
            (todo) => todo.id == id
                ? todo.copyWith(title: title, content: content)
                : todo,
          )
          .toList();
    });
  }
}
