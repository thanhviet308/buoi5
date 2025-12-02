import 'package:flutter_test/flutter_test.dart';
import 'package:bai3/domain/entities/post.dart';

void main() {
  group('Post Entity Tests', () {
    test('should create a Post with all required fields', () {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2', 'user3'],
      );

      // Assert
      expect(post.id, '1');
      expect(post.userId, 'user1');
      expect(post.username, 'testuser');
      expect(post.imageUrl, 'https://example.com/image.jpg');
      expect(post.description, 'Test description');
      expect(post.likedBy, ['user2', 'user3']);
      expect(post.likeCount, 2);
    });

    test('should return correct like count', () {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2', 'user3', 'user4'],
      );

      // Assert
      expect(post.likeCount, 3);
    });

    test('should return 0 like count when likedBy is empty', () {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: [],
      );

      // Assert
      expect(post.likeCount, 0);
    });

    test('should correctly identify if user liked the post', () {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2', 'user3'],
      );

      // Assert
      expect(post.isLikedBy('user2'), true);
      expect(post.isLikedBy('user3'), true);
      expect(post.isLikedBy('user1'), false);
      expect(post.isLikedBy('user4'), false);
    });

    test('should create a copy with updated fields', () {
      // Arrange
      final originalPost = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2'],
      );

      // Act
      final updatedPost = originalPost.copyWith(
        description: 'Updated description',
        likedBy: ['user2', 'user3'],
      );

      // Assert
      expect(updatedPost.id, originalPost.id);
      expect(updatedPost.userId, originalPost.userId);
      expect(updatedPost.username, originalPost.username);
      expect(updatedPost.imageUrl, originalPost.imageUrl);
      expect(updatedPost.description, 'Updated description');
      expect(updatedPost.likedBy, ['user2', 'user3']);
      expect(updatedPost.likeCount, 2);
    });

    test('should create a copy with all fields unchanged when no parameters provided', () {
      // Arrange
      final originalPost = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2'],
      );

      // Act
      final copiedPost = originalPost.copyWith();

      // Assert
      expect(copiedPost.id, originalPost.id);
      expect(copiedPost.userId, originalPost.userId);
      expect(copiedPost.username, originalPost.username);
      expect(copiedPost.imageUrl, originalPost.imageUrl);
      expect(copiedPost.description, originalPost.description);
      expect(copiedPost.likedBy, originalPost.likedBy);
    });
  });
}

