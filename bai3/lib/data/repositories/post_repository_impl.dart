import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../data_sources/firestore_data_source.dart';
import '../data_sources/cloudinary_data_source.dart';
import 'dart:io';

class PostRepositoryImpl implements PostRepository {
  final FirestoreDataSource _firestoreDataSource;
  final CloudinaryDataSource _cloudinaryDataSource;

  PostRepositoryImpl(
    this._firestoreDataSource,
    this._cloudinaryDataSource,
  );

  @override
  Stream<List<Post>> getPosts() {
    return _firestoreDataSource.getPosts();
  }

  @override
  Future<Post> createPost({
    required String userId,
    required String username,
    required String imageUrl,
    required String description,
  }) {
    return _firestoreDataSource.createPost(
      userId: userId,
      username: username,
      imageUrl: imageUrl,
      description: description,
    );
  }

  Future<Post> uploadImageAndCreatePost({
    required File imageFile,
    required String userId,
    required String username,
    required String description,
  }) async {
    String? uploadedImageUrl;
    
    try {
      print('📸 Bắt đầu upload ảnh và tạo post...');
      
      // Upload ảnh lên Cloudinary (MIỄN PHÍ, nhanh, sync được)
      print('☁️ Đang upload ảnh lên Cloudinary...');
      uploadedImageUrl = await _cloudinaryDataSource.uploadImage(imageFile, userId);
      print('✅ Upload Cloudinary thành công: $uploadedImageUrl');
      
      // Lưu post vào Firestore với timeout
      print('💾 Đang lưu post vào Firestore...');
      try {
        final post = await createPost(
          userId: userId,
          username: username,
          imageUrl: uploadedImageUrl,
          description: description,
        ).timeout(
          const Duration(seconds: 12),
          onTimeout: () {
            throw Exception('Firestore timeout: Vui lòng kiểm tra kết nối');
          },
        );
        print('✅ Tạo post thành công!');
        return post;
      } catch (firestoreError) {
        // Nếu Firestore lỗi nhưng ảnh đã upload thành công
        print('⚠️ Ảnh đã upload lên Cloudinary nhưng lưu Firestore thất bại');
        print('⚠️ URL ảnh: $uploadedImageUrl');
        rethrow; // Vẫn throw để UI hiển thị lỗi
      }
    } catch (e) {
      print('❌ Lỗi trong uploadImageAndCreatePost: $e');
      // Nếu ảnh đã upload nhưng Firestore lỗi, vẫn throw để user biết
      rethrow;
    }
  }

  @override
  Future<void> toggleLike(String postId, String userId) {
    return _firestoreDataSource.toggleLike(postId, userId);
  }
}

