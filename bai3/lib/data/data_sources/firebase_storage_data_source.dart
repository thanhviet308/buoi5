import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageDataSource {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadImage(File imageFile, String userId) async {
    try {
      // Tạo tên file unique với extension
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = imageFile.path.split('.').last;
      final fileName = '${timestamp}_$userId.$extension';

      // Tạo reference với đường dẫn posts/
      final ref = _storage.ref().child('posts/$fileName');

      // Upload file với metadata
      final uploadTask = ref.putFile(
        imageFile,
        SettableMetadata(
          contentType: 'image/$extension',
          customMetadata: {
            'uploadedBy': userId,
            'uploadedAt': DateTime.now().toIso8601String(),
          },
        ),
      );

      // Đợi upload hoàn tất
      final snapshot = await uploadTask;

      // Lấy download URL sau khi upload thành công
      final downloadURL = await snapshot.ref.getDownloadURL();

      return downloadURL;
    } on FirebaseException catch (e) {
      // Xử lý lỗi Firebase cụ thể
      String errorMessage = 'Lỗi upload ảnh: ';
      switch (e.code) {
        case 'unauthorized':
          errorMessage +=
              'Không có quyền upload. Vui lòng kiểm tra Storage Rules.';
          break;
        case 'canceled':
          errorMessage += 'Upload bị hủy.';
          break;
        case 'unknown':
          errorMessage += 'Lỗi không xác định.';
          break;
        default:
          errorMessage += e.message ?? e.code;
      }
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('Image upload failed: $e');
    }
  }
}
