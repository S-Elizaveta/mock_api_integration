/// Post model representing a post from JSONPlaceholder API
class Post {
  final int id;
  final int userId;
  final String title;
  final String body;

  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  /// Creates a Post instance from a JSON map
  factory Post.fromJson(Map<String, dynamic> json) {
    try {
      return Post(
        id: _parseInt(json['id']),
        userId: _parseInt(json['userId']),
        title: _parseString(json['title']),
        body: _parseString(json['body']),
      );
    } catch (e) {
      throw FormatException(
        'Failed to parse Post from JSON: $e',
        json,
      );
    }
  }

  /// Converts the Post instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'body': body,
    };
  }

  /// Helper method to safely parse integers from JSON
  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.parse(value);
    throw FormatException('Expected int, got ${value.runtimeType}');
  }

  /// Helper method to safely parse strings from JSON
  static String _parseString(dynamic value) {
    if (value is String) return value;
    if (value == null) return '';
    return value.toString();
  }

  /// Creates a copy of the Post with optional field updates
  Post copyWith({
    int? id,
    int? userId,
    String? title,
    String? body,
  }) {
    return Post(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  @override
  String toString() {
    return 'Post(id: $id, userId: $userId, title: $title, body: $body)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Post &&
        other.id == id &&
        other.userId == userId &&
        other.title == title &&
        other.body == body;
  }

  @override
  int get hashCode {
    return Object.hash(id, userId, title, body);
  }
}
