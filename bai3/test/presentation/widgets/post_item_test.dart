import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bai3/presentation/widgets/post_item.dart';
import 'package:bai3/domain/entities/post.dart';

void main() {
  group('PostItem Widget Tests', () {
    testWidgets('should display post information correctly', (WidgetTester tester) async {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2'],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user3',
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('testuser'), findsOneWidget);
      expect(find.text('Test description'), findsOneWidget);
      expect(find.text('1'), findsOneWidget); // Like count
    });

    testWidgets('should display liked icon when user has liked the post', (WidgetTester tester) async {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2'],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user2', // User who liked the post
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsNothing);
    });

    testWidgets('should display unliked icon when user has not liked the post', (WidgetTester tester) async {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: ['user2'],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user3', // User who hasn't liked the post
            ),
          ),
        ),
      );

      // Assert
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsNothing);
    });

    testWidgets('should call onLike callback when like button is tapped', (WidgetTester tester) async {
      // Arrange
      bool likeCallbackCalled = false;
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: DateTime(2024, 1, 1),
        likedBy: [],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user2',
              onLike: () {
                likeCallbackCalled = true;
              },
            ),
          ),
        ),
      );

      // Find and tap the like button
      final likeButton = find.byIcon(Icons.favorite_border);
      expect(likeButton, findsOneWidget);
      await tester.tap(likeButton);
      await tester.pump();

      // Assert
      expect(likeCallbackCalled, true);
    });

    testWidgets('should display correct like count', (WidgetTester tester) async {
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

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user5',
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('3'), findsOneWidget); // Like count
    });

    testWidgets('should handle empty description', (WidgetTester tester) async {
      // Arrange
      final post = Post(
        id: '1',
        userId: 'user1',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: '',
        createdAt: DateTime(2024, 1, 1),
        likedBy: [],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostItem(
              post: post,
              currentUserId: 'user2',
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('testuser'), findsOneWidget);
      // Description should not be displayed when empty
    });
  });
}

