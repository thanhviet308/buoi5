# Hướng dẫn BẬT Firestore API

## ⚠️ Lỗi hiện tại

```
PERMISSION_DENIED: Cloud Firestore API has not been used in project flutter-app-tutorial-cbb83 before or it is disabled.
```

## ✅ Cách sửa (5 phút)

### Bước 1: Bật Firestore API

1. Click vào link này (hoặc copy vào browser):
   ```
   https://console.developers.google.com/apis/api/firestore.googleapis.com/overview?project=flutter-app-tutorial-cbb83
   ```

2. Hoặc làm thủ công:
   - Vào [Google Cloud Console](https://console.cloud.google.com)
   - Chọn project: `flutter-app-tutorial-cbb83`
   - Vào **APIs & Services** → **Library**
   - Tìm "Cloud Firestore API"
   - Click **Enable**

### Bước 2: Đợi vài phút

- Sau khi bật, đợi 2-5 phút để API propagate
- Có thể cần restart app

### Bước 3: Test lại

1. Restart app: `flutter run`
2. Thử upload ảnh lại
3. Kiểm tra console log

## 🔍 Kiểm tra đã bật chưa

1. Vào [Google Cloud Console](https://console.cloud.google.com)
2. Chọn project `flutter-app-tutorial-cbb83`
3. Vào **APIs & Services** → **Enabled APIs**
4. Tìm "Cloud Firestore API" → Phải thấy **ENABLED** ✅

## ⚡ Nhanh nhất

Click link này và bật:
https://console.developers.google.com/apis/api/firestore.googleapis.com/overview?project=flutter-app-tutorial-cbb83

