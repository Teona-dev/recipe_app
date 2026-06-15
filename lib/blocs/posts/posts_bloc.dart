import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/post.dart';
import '../../services/post_service.dart';
import 'posts_event.dart';
import 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final PostService postService;

  StreamSubscription<List<Post>>? _subscription;

  PostsBloc(this.postService) : super(PostsInitial()) {
    on<LoadPostsEvent>(_loadPosts);
    on<AddPostEvent>(_addPost);
    on<_PostsUpdatedEvent>(_postsUpdated);
    on<_PostsErrorEvent>(_postsError);
  }

  Future<void> _loadPosts(
    LoadPostsEvent event,
    Emitter<PostsState> emit,
  ) async {
    emit(PostsLoading());

    await _subscription?.cancel();

    _subscription = postService.getPosts().listen(
      (posts) {
        add(_PostsUpdatedEvent(posts));
      },
      onError: (_) {
        add(_PostsErrorEvent('Ошибка загрузки постов'));
      },
    );
  }

  Future<void> _addPost(
    AddPostEvent event,
    Emitter<PostsState> emit,
  ) async {
    try {
      await postService.addPost(event.post);
    } catch (_) {
      emit(PostsError('Ошибка добавления поста'));
    }
  }

  void _postsUpdated(
    _PostsUpdatedEvent event,
    Emitter<PostsState> emit,
  ) {
    emit(PostsLoaded(event.posts));
  }

  void _postsError(
    _PostsErrorEvent event,
    Emitter<PostsState> emit,
  ) {
    emit(PostsError(event.message));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}

class _PostsUpdatedEvent extends PostsEvent {
  final List<Post> posts;

  _PostsUpdatedEvent(this.posts);
}

class _PostsErrorEvent extends PostsEvent {
  final String message;

  _PostsErrorEvent(this.message);
}