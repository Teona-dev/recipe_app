class Post {
  final String id;
  final String userName;
  final String text;
  final String recipeTitle;
  final String imagePath;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.userName,
    required this.text,
    required this.recipeTitle,
    required this.imagePath,
    required this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json, String id) {
    return Post(
      id: id,
      userName: json['userName'] ?? 'Пользователь',
      text: json['text'] ?? '',
      recipeTitle: json['recipeTitle'] ?? '',
      imagePath: json['imagePath'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'text': text,
      'recipeTitle': recipeTitle,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}