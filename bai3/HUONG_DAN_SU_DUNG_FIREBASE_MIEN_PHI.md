# Hướng dẫn sử dụng Firebase MIỄN PHÍ

## ✅ Đảm bảo bạn đang dùng Free Tier

### 1. Kiểm tra billing trong Firebase Console

1. Vào [Firebase Console](https://console.firebase.google.com)
2. Chọn project của bạn
3. Vào **⚙️ Settings** → **Usage and billing**
4. Đảm bảo **"Blaze Plan"** CHƯA được bật
5. Nếu thấy "Spark Plan" → Bạn đang dùng FREE! ✅

### 2. Giới hạn Free Tier (Spark Plan)

#### Authentication:
- ✅ **50,000 MAU** (Monthly Active Users) - Đủ cho bài tập!

#### Firestore Database:
- ✅ **50,000 reads/ngày**
- ✅ **20,000 writes/ngày**
- ✅ **20,000 deletes/ngày**
- ✅ **1GB storage**

#### Storage:
- ✅ **5GB storage**
- ✅ **1GB download/ngày**
- ✅ **10,000 uploads/ngày**

#### Hosting:
- ✅ **10GB storage**
- ✅ **360MB/ngày transfer**

**→ Đủ cho bài tập và app nhỏ!**

---

## 🚨 Lưu ý quan trọng để KHÔNG bị tính phí

### ❌ KHÔNG bật Blaze Plan
- Blaze Plan = Pay-as-you-go (có thể tốn phí)
- Spark Plan = Hoàn toàn miễn phí
- **Đừng click "Upgrade to Blaze"**

### ✅ Cách sử dụng an toàn:

1. **Theo dõi Usage:**
   - Vào Firebase Console → **Usage and billing**
   - Xem usage hàng ngày
   - Nếu gần giới hạn → Dừng test

2. **Giới hạn test:**
   - Không test quá nhiều lần
   - Xóa data cũ nếu cần
   - Dùng ít users để test

3. **Tắt các service không dùng:**
   - Chỉ bật Authentication, Firestore, Storage
   - Tắt các service khác (Functions, Hosting nếu không dùng)

---

## 📝 Setup Firebase cho app (Bước theo bước)

### Bước 1: Tạo Firebase Project (Nếu chưa có)

1. Vào [Firebase Console](https://console.firebase.google.com)
2. Click **"Add project"**
3. Đặt tên project (ví dụ: `my-social-app`)
4. **KHÔNG** bật Google Analytics (để đơn giản)
5. Click **"Create project"**
6. Chọn **"Spark Plan"** (FREE) khi được hỏi

### Bước 2: Thêm Android App

1. Trong project, click icon **Android** (hoặc **Add app**)
2. Nhập **Package name**: `com.example.bai3` (xem trong `android/app/build.gradle.kts`)
3. Download file `google-services.json`
4. Copy vào `android/app/google-services.json`

### Bước 3: Bật Authentication

1. Vào **Authentication** → **Get started**
2. Vào tab **Sign-in method**
3. Bật **Email/Password**
4. Click **Save**

### Bước 4: Tạo Firestore Database

1. Vào **Firestore Database** → **Create database**
2. Chọn **Start in test mode** (cho development)
3. Chọn location (gần nhất với bạn)
4. Click **Enable**

**Test mode rules:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2024, 12, 31);
    }
  }
}
```
⚠️ **Lưu ý:** Test mode chỉ cho phép 30 ngày. Sau đó cần update rules.

**Production rules (an toàn hơn):**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /posts/{postId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

### Bước 5: Bật Storage

1. Vào **Storage** → **Get started**
2. Chọn **Start in test mode**
3. Chọn location
4. Click **Done**

**Test mode rules:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.time < timestamp.date(2024, 12, 31);
    }
  }
}
```

**Production rules:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /posts/{imageId} {
      allow read: if true;
      allow write: if request.auth != null
                   && request.resource.size < 5 * 1024 * 1024;
    }
  }
}
```

---

## 🎯 Checklist hoàn thành

- [ ] Firebase project đã tạo (Spark Plan)
- [ ] `google-services.json` đã copy vào `android/app/`
- [ ] Authentication đã bật (Email/Password)
- [ ] Firestore Database đã tạo
- [ ] Storage đã bật
- [ ] Rules đã cấu hình
- [ ] App đã chạy và test thành công

---

## 🧪 Test app

1. Chạy app: `flutter run`
2. Đăng ký tài khoản mới
3. Đăng nhập
4. Upload ảnh
5. Xem danh sách posts

---

## 📊 Kiểm tra Usage (Để không bị tính phí)

1. Vào Firebase Console
2. **⚙️ Settings** → **Usage and billing**
3. Xem các metrics:
   - Firestore: Reads, Writes, Storage
   - Storage: Storage used, Downloads
   - Authentication: MAU

Nếu thấy gần giới hạn → Dừng test hoặc xóa data cũ.

---

## ❓ FAQ

**Q: Có bị tính phí không?**
A: KHÔNG, nếu bạn dùng Spark Plan và trong giới hạn free tier.

**Q: Làm sao biết đang dùng free tier?**
A: Vào Settings → Usage and billing, thấy "Spark Plan" = FREE.

**Q: Có cần thẻ tín dụng không?**
A: KHÔNG, Spark Plan không cần thẻ tín dụng.

**Q: Nếu vượt giới hạn thì sao?**
A: Service sẽ bị tạm dừng, KHÔNG bị tính phí (vì Spark Plan).

---

## 🎉 Kết luận

**Firebase Spark Plan = HOÀN TOÀN MIỄN PHÍ** cho:
- ✅ Bài tập
- ✅ App nhỏ
- ✅ Learning/Development
- ✅ Prototype

Chỉ cần:
1. Đừng upgrade lên Blaze Plan
2. Theo dõi usage
3. Trong giới hạn free tier

**Bạn có thể yên tâm sử dụng!** 🚀

