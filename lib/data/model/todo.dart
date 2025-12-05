class Todo {
  final String title;
  final String content;
  final bool isDone;
  final bool favorite;

  Todo({
    required this.title,
    required this.content,
    this.isDone = false,
    this.favorite = false,
  });
}
