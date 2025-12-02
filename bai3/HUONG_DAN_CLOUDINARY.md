# Hướng dẫn sửa lỗi Cloudinary 400

## 🔍 Nguyên nhân lỗi 400

Lỗi 400 từ Cloudinary thường do:
1. Upload preset không đúng hoặc chưa kích hoạt
2. Parameters conflict
3. File quá lớn (>10MB cho free tier)

## ✅ Cách sửa

### Bước 1: Kiểm tra Upload Preset

1. Vào [Cloudinary Console](https://console.cloudinary.com)
2. Vào **Settings** → **Upload** → **Upload presets**
3. Tìm preset `flutter_preset`
4. Đảm bảo:
   - ✅ Preset đã được **tạo** và **kích hoạt**
   - ✅ **Mode** là **"Unsigned"** (không cần API key)
   - ✅ **Signing mode** là **"Unsigned"**

### Bước 2: Kiểm tra Preset Settings

Trong preset `flutter_preset`, đảm bảo:
- ✅ **Overwrite**: false
- ✅ **Use filename**: false  
- ✅ **Unique filename**: false (hoặc true - tùy bạn)
- ✅ **Use filename as display name**: true

### Bước 3: Test lại

1. Chạy app: `flutter run`
2. Thử upload ảnh
3. Xem console log để thấy error message chi tiết

## 🔧 Nếu vẫn lỗi

### Option 1: Tạo preset mới

1. Vào **Upload presets** → **+ Add Upload Preset**
2. Đặt tên: `flutter_preset` (hoặc tên khác)
3. Chọn **Signing mode**: **Unsigned**
4. Settings:
   - Overwrite: false
   - Use filename: false
   - Unique filename: true
   - Use filename as display name: true
5. Click **Save**

### Option 2: Kiểm tra Cloud Name

Đảm bảo cloud name trong code đúng:
```dart
static const String cloudName = 'dghn63ipx'; // Kiểm tra lại trong console
```

### Option 3: Kiểm tra file size

Free tier Cloudinary giới hạn:
- Max file size: 10MB
- Nếu ảnh > 10MB → resize trước khi upload

## 📝 Code hiện tại

Code đã được đơn giản hóa, chỉ gửi:
- `upload_preset`: `flutter_preset`
- File: ảnh từ image picker

Các settings khác đã được cấu hình trong preset.

## 🐛 Debug

Nếu vẫn lỗi, check console log:
- Sẽ in ra: `Cloudinary Error Response: ...`
- Copy error message và kiểm tra trong Cloudinary docs

## ✅ Sau khi sửa

1. Restart app
2. Thử upload lại
3. Ảnh sẽ được lưu trên Cloudinary và trả về URL

