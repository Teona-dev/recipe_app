class Recipe {
  final int id;
  final String title;
  final String image;
  final int readyInMinutes;

  Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.readyInMinutes,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      readyInMinutes: json['readyInMinutes'] ?? 0,
    );
  }
}