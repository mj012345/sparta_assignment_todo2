import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:to_do_app/data/model/todo.dart';

class TodoRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'todos';

  Future<List<Todo>> getTodos() async {
    final colRef = _firestore.collection(_collectionName);
    final querySnapshot = await colRef.get();
    final documents = querySnapshot.docs;

    List<Todo> todos = [];

    for (var i = 0; i < documents.length; i++) {
      final doc = documents[i];
      final data = doc.data();

      final todo = Todo.fromJson({
        'id': doc.id,
        'title': data['title'],
        'content': data['content'],
        'isDone': data['isDone'],
        'favorite': data['favorite'],
      });

      todos.add(todo);
    }

    return todos;
  }
}
