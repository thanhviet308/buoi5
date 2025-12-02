import 'dart:io';
import '../entities/post.dart';

abstract class PostRepository {
  Stream<List<Post>> getPosts();
  Future<Post> createPost({
    required String userId,
    required String username,
    required String imageUrl,
    required String description,
  });
  Future<Post> uploadImageAndCreatePost({
    required File imageFile,
    required String userId,
    required String username,
    required String description,
  });
  Future<void> toggleLike(String postId, String userId);
}

