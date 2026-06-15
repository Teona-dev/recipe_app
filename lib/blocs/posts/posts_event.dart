import '../../models/post.dart';

abstract class PostsEvent {}

class LoadPostsEvent extends PostsEvent {}

class AddPostEvent extends PostsEvent {
  final Post post;

  AddPostEvent(this.post);
}
