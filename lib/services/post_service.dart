import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/post.dart';

class PostService {
  final CollectionReference postsRef =
      FirebaseFirestore.instance.collection('posts');

  Stream<List<Post>> getPosts() {
    return postsRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Post.fromJson(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  Future<void> addPost(Post post) async {
    await postsRef.add(post.toJson());
  }
}