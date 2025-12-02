import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

/// Cloudinary Data Source - Upload ảnh lên Cloudinary (MIỄN PHÍ)
/// Cloud name: dghn63ipx
/// Upload preset: flutter_preset (unsigned)
class CloudinaryDataSource {
  // Thông tin Cloudinary từ console của bạn
  static const String cloudName = 'dghn63ipx';
  static const String uploadPreset = 'flutter_preset';
  static const String uploadUrl =
      'https://api.cloudinary.com/v1_1/$cloudName/image/upload';

  /// Upload ảnh lên Cloudinary và trả về URL
  /// Tự động compress ảnh để upload nhanh hơn
  Future<String> uploadImage(File imageFile, String userId) async {
    try {
      // Kiểm tra file size trước
      final originalSize = await imageFile.length();

      File fileToUpload = imageFile;

      // Chỉ compress nếu file > 500KB để tiết kiệm thời gian
      if (originalSize > 500 * 1024) {
        print(
          '🗜️ File lớn (${(originalSize / 1024).toStringAsFixed(2)}KB), đang compress...',
        );
        final tempDir = await getTemporaryDirectory();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final compressedPath = path.join(
          tempDir.path,
          'compressed_$timestamp.jpg',
        );

        // Compress nhanh hơn với quality thấp hơn và size nhỏ hơn
        final compressedFile = await FlutterImageCompress.compressAndGetFile(
          imageFile.absolute.path,
          compressedPath,
          quality: 70, // Giảm quality để nhanh hơn
          minWidth: 800, // Giảm size để nhanh hơn
          minHeight: 800,
          format: CompressFormat.jpeg,
        );

        if (compressedFile != null) {
          fileToUpload = File(compressedFile.path);
          final newSize = await fileToUpload.length();
          print(
            '✅ Compress xong: ${(originalSize / 1024).toStringAsFixed(2)}KB → ${(newSize / 1024).toStringAsFixed(2)}KB',
          );
        }
      } else {
        print(
          '⚡ File nhỏ (${(originalSize / 1024).toStringAsFixed(2)}KB), bỏ qua compress',
        );
      }

      // Tạo multipart request
      final request = http.MultipartRequest('POST', Uri.parse(uploadUrl));

      // Thêm file đã compress
      request.files.add(
        await http.MultipartFile.fromPath('file', fileToUpload.path),
      );

      // Chỉ thêm upload_preset (đủ cho unsigned preset)
      // Các settings khác đã được cấu hình trong preset
      request.fields['upload_preset'] = uploadPreset;

      // Gửi request với timeout
      print('🔄 Bắt đầu upload ảnh lên Cloudinary...');
      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Upload timeout sau 30 giây. Vui lòng thử lại.');
        },
      );

      print('📤 Đã gửi request, đang đợi response...');
      final response = await http.Response.fromStream(streamedResponse).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Đọc response timeout. Vui lòng thử lại.');
        },
      );

      print('📥 Nhận được response: Status ${response.statusCode}');

      // Debug: In response để xem lỗi chi tiết
      if (response.statusCode != 200) {
        print('❌ Cloudinary Error Response: ${response.body}');
      } else {
        print('✅ Upload thành công!');
      }

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body) as Map<String, dynamic>;
        final imageUrl =
            responseData['secure_url'] as String? ??
            responseData['url'] as String?;

        if (imageUrl != null && imageUrl.isNotEmpty) {
          return imageUrl;
        } else {
          throw Exception(
            'Không nhận được URL từ Cloudinary. Response: ${response.body}',
          );
        }
      } else {
        try {
          final errorData = json.decode(response.body) as Map<String, dynamic>;
          final errorMessage = errorData['error']?['message'] as String?;
          final fullError = errorData.toString();
          throw Exception(
            'Lỗi upload Cloudinary (${response.statusCode}): ${errorMessage ?? fullError}',
          );
        } catch (e) {
          throw Exception(
            'Lỗi upload Cloudinary (${response.statusCode}): ${response.body}',
          );
        }
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Lỗi upload ảnh lên Cloudinary: $e');
    }
  }
}
