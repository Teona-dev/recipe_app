import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/local_storage_service.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final LocalStorageService localStorage;

  ProfileCubit(this.localStorage)
      : super(
          ProfileState(
            name: 'Студент',
            avatarPath: '',
          ),
        );

  void loadProfile() {
    emit(
      ProfileState(
        name: localStorage.getUserName(),
        avatarPath: localStorage.getAvatarPath(),
      ),
    );
  }

  Future<void> updateName(String name) async {
    await localStorage.saveUserName(name);
    emit(state.copyWith(name: name));
  }

  Future<void> updateAvatar(String path) async {
    await localStorage.saveAvatarPath(path);
    emit(state.copyWith(avatarPath: path));
  }

  Future<void> logout() async {
    await localStorage.clear();
    emit(
      ProfileState(
        name: 'Студент',
        avatarPath: '',
      ),
    );
  }
}