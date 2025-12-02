import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_image_compress/flutter_image_compress.dart';

/// Local Storage Data Source - Lưu ảnh trên thiết bị (100% miễn phí)
class LocalStorageDataSource {
  /// Lưu ảnh vào thư mục app và trả về đường dẫn local
  /// Tự động resize và compress để upload nhanh hơn
  Future<String> saveImage(File imageFile, String userId) async {
    try {
      // Lấy thư mục documents của app
      final appDir = await getApplicationDocumentsDirectory();
      
      // Tạo thư mục posts nếu chưa có
      final postsDir = Directory(path.join(appDir.path, 'posts'));
      if (!await postsDir.exists()) {
        await postsDir.create(recursive: true);
      }
      
      // Tạo tên file unique
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = '.jpg'; // Luôn dùng jpg để compress tốt hơn
      final fileName = '${timestamp}_$userId$extension';
      
      // Đường dẫn file đích
      final savedFile = File(path.join(postsDir.path, fileName));
      
      // Resize và compress ảnh để upload nhanh hơn
      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        imageFile.absolute.path,
        savedFile.absolute.path,
        quality: 85, // Chất lượng ảnh (0-100)
        minWidth: 1024, // Max width
        minHeight: 1024, // Max height
        format: CompressFormat.jpeg,
      );
      
      if (compressedFile == null) {
        // Nếu compress thất bại, copy file gốc
        await imageFile.copy(savedFile.path);
      }
      
      // Trả về đường dẫn local (dùng để hiển thị)
      return savedFile.path;
    } catch (e) {
      throw Exception('Lỗi lưu ảnh: $e');
    }
  }
  
  /// Xóa ảnh cũ (optional - để cleanup)
  Future<void> deleteImage(String imagePath) async {
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      // Ignore lỗi xóa file
    }
  }
}

