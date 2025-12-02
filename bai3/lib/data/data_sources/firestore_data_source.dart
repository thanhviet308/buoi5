import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/post.dart';
import '../models/post_model.dart';

class FirestoreDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Post>> getPosts() {
    return _firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PostModel.fromFirestore(doc))
            .toList());
  }

  Future<Post> createPost({
    required String userId,
    required String username,
    required String imageUrl,
    required String description,
  }) async {
    try {
      final docRef = _firestore.collection('posts').doc();
      final post = PostModel(
        id: docRef.id,
        userId: userId,
        username: username,
        imageUrl: imageUrl,
        description: description,
        createdAt: DateTime.now(),
        likedBy: [],
      );
      
      // Thêm timeout 10 giây để tránh treo
      await docRef.set(post.toFirestore()).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Firestore timeout: Vui lòng kiểm tra kết nối và thử lại');
        },
      );
      return post;
    } catch (e) {
      // Kiểm tra lỗi PERMISSION_DENIED và hiển thị hướng dẫn
      final errorMsg = e.toString();
      if (errorMsg.contains('PERMISSION_DENIED') || 
          errorMsg.contains('API has not been used') ||
          errorMsg.contains('is disabled')) {
        throw Exception(
          'Firestore API chưa được bật!\n\n'
          'Vui lòng bật Firestore API tại:\n'
          'https://console.developers.google.com/apis/api/firestore.googleapis.com/overview?project=flutter-app-tutorial-cbb83\n\n'
          'Sau khi bật, đợi 2-3 phút rồi thử lại.'
        );
      }
      throw Exception('Lỗi lưu post: $e');
    }
  }

  Future<void> toggleLike(String postId, String userId) async {
    try {
      final postRef = _firestore.collection('posts').doc(postId);
      final postDoc = await postRef.get();
      
      if (!postDoc.exists) {
        throw Exception('Post not found');
      }
      
      final data = postDoc.data()!;
      final likedBy = List<String>.from(data['likedBy'] as List? ?? []);
      
      if (likedBy.contains(userId)) {
        likedBy.remove(userId);
      } else {
        likedBy.add(userId);
      }
      
      await postRef.update({'likedBy': likedBy});
    } catch (e) {
      throw Exception('Toggle like failed: $e');
    }
  }
}

