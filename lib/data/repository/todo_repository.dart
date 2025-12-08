import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:to_do_app/data/model/todo.dart';

class TodoRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'todos';

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(_collectionName);

  Future<List<Todo>> getTodos() async {
    final querySnapshot = await _collection
        .orderBy('createdAt', descending: true)
        .get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data();
      return Todo.fromJson({
        'id': doc.id,
        'title': data['title'],
        'content': data['content'],
        'isDone': data['isDone'] ?? false,
        'favorite': data['favorite'] ?? false,
      });
    }).toList();
  }

  Future<Todo> addTodo({required String title, required String content}) async {
    final docRef = await _collection.add({
      'title': title,
      'content': content,
      'isDone': false,
      'favorite': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return Todo(
      id: docRef.id,
      title: title,
      content: content,
      isDone: false,
      favorite: false,
    );
  }

  Future<void> deleteTodo(String id) async {
    await _collection.doc(id).delete();
  }

  Future<void> toggleDone(String id, bool current) async {
    await _collection.doc(id).update({'isDone': !current});
  }

  Future<void> toggleFavorite(String id, bool current) async {
    await _collection.doc(id).update({'favorite': !current});
  }

  Future<void> updateTodo({
    required String id,
    required String title,
    required String content,
  }) async {
    await _collection.doc(id).update({'title': title, 'content': content});
  }
}
