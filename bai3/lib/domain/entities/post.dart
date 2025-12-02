class Post {
  final String id;
  final String userId;
  final String username;
  final String imageUrl;
  final String description;
  final DateTime createdAt;
  final List<String> likedBy;

  Post({
    required this.id,
    required this.userId,
    required this.username,
    required this.imageUrl,
    required this.description,
    required this.createdAt,
    this.likedBy = const [],
  });

  int get likeCount => likedBy.length;

  bool isLikedBy(String userId) => likedBy.contains(userId);

  Post copyWith({
    String? id,
    String? userId,
    String? username,
    String? imageUrl,
    String? description,
    DateTime? createdAt,
    List<String>? likedBy,
  }) {
    return Post(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      likedBy: likedBy ?? this.likedBy,
    );
  }
}

