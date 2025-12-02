# Hướng dẫn cấu hình Firebase Storage

## Lỗi hiện tại
Lỗi `[firebase_storage/object-not-found]` thường xảy ra khi Firebase Storage chưa được cấu hình đúng.

## Các bước khắc phục:

### 1. Bật Firebase Storage trong Console

1. Vào [Firebase Console](https://console.firebase.google.com)
2. Chọn project của bạn (`flutter-app-tutorial-cbb83`)
3. Vào **Storage** ở menu bên trái
4. Click **Get started** nếu chưa bật
5. Chọn **Start in test mode** (để test nhanh) hoặc **Start in production mode**

### 2. Cấu hình Storage Rules

Vào tab **Rules** trong Storage và cập nhật rules như sau:

#### Cho môi trường test (dễ dàng):
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

#### Cho production (an toàn hơn):
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // Cho phép đọc ảnh công khai
    match /posts/{imageId} {
      allow read: if true;
      allow write: if request.auth != null 
                   && request.resource.size < 5 * 1024 * 1024  // Max 5MB
                   && request.resource.contentType.matches('image/.*');
    }
  }
}
```

### 3. Kiểm tra Storage Bucket

1. Vào **Project Settings** (⚙️) → **General**
2. Scroll xuống phần **Your apps**
3. Kiểm tra xem **Storage bucket** đã được tạo chưa
4. Nếu chưa có, Storage sẽ tự động tạo khi bạn bật lần đầu

### 4. Test lại

Sau khi cấu hình xong:
1. Chạy lại app: `flutter run`
2. Thử upload ảnh mới
3. Kiểm tra trong Firebase Console → Storage để xem file đã được upload chưa

## Lưu ý

- **Test mode rules** cho phép mọi người dùng đã đăng nhập upload/đọc file
- **Production rules** nên được cấu hình cẩn thận hơn để bảo mật
- File upload có giới hạn kích thước (mặc định 5MB trong rules trên)

