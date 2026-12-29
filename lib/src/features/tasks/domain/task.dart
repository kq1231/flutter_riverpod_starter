/// Something to do. Models are immutable: a change makes a new one.
class Task {
  const Task({required this.id, required this.title, this.isDone = false});

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'] as String,
    title: json['title'] as String,
    isDone: json['is_done'] as bool,
  );

  final String id;
  final String title;
  final bool isDone;

  static const maxTitleLength = 80;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'is_done': isDone,
  };

  Task copyWith({String? title, bool? isDone}) =>
      Task(id: id, title: title ?? this.title, isDone: isDone ?? this.isDone);

  /// Why [title] cannot be used, or null when it can.
  static String? titleError(String title) {
    final length = title.trim().length;
    if (length == 0) return 'Write what there is to do.';
    if (length > maxTitleLength) {
      return 'Keep it under ${maxTitleLength + 1} characters.';
    }
    return null;
  }
}
