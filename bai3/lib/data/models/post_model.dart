import '../../domain/entities/post.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel extends Post {
  PostModel({
    required super.id,
    required super.userId,
    required super.username,
    required super.imageUrl,
    required super.description,
    required super.createdAt,
    super.likedBy,
  });

  factory PostModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PostModel(
      id: doc.id,
      userId: data['userId'] as String,
      username: data['username'] as String,
      imageUrl: data['imageUrl'] as String,
      description: data['description'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      likedBy: List<String>.from(data['likedBy'] as List? ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'username': username,
      'imageUrl': imageUrl,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
      'likedBy': likedBy,
    };
  }

  factory PostModel.fromPost(Post post) {
    return PostModel(
      id: post.id,
      userId: post.userId,
      username: post.username,
      imageUrl: post.imageUrl,
      description: post.description,
      createdAt: post.createdAt,
      likedBy: post.likedBy,
    );
  }
}

