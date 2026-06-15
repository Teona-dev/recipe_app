class AppUser {
  final String name;
  final String avatarPath;

  AppUser({
    required this.name,
    required this.avatarPath,
  });

  factory AppUser.empty() {
    return AppUser(
      name: 'Студент',
      avatarPath: '',
    );
  }
}