class ProfileState {
  final String name;
  final String avatarPath;

  ProfileState({
    required this.name,
    required this.avatarPath,
  });

  ProfileState copyWith({
    String? name,
    String? avatarPath,
  }) {
    return ProfileState(
      name: name ?? this.name,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}