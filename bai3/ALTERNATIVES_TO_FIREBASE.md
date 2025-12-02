# Các giải pháp thay thế Firebase (Miễn phí)

## 🔥 Firebase Free Tier (Hiện tại)

### Giới hạn miễn phí:
- **Authentication**: 50,000 MAU (Monthly Active Users)
- **Firestore**: 50,000 reads, 20,000 writes, 20,000 deletes/ngày
- **Storage**: 5GB lưu trữ, 1GB download/ngày
- **Hosting**: 10GB storage, 360MB/ngày transfer

**→ Đủ cho bài tập và app nhỏ!**

---

## 🆓 Các giải pháp thay thế MIỄN PHÍ

### 1. **Supabase** ⭐ (Khuyên dùng)
- **100% miễn phí** cho personal projects
- Tương tự Firebase nhưng open-source
- PostgreSQL database (mạnh hơn Firestore)
- Authentication built-in
- Storage: 1GB miễn phí
- Real-time subscriptions

**Package Flutter:**
```yaml
dependencies:
  supabase_flutter: ^2.0.0
```

**Ưu điểm:**
- ✅ Miễn phí hoàn toàn
- ✅ Open source
- ✅ PostgreSQL (SQL queries)
- ✅ Self-host được

---

### 2. **Appwrite** ⭐
- **100% miễn phí** (self-host hoặc cloud)
- Backend-as-a-Service
- Authentication, Database, Storage
- Real-time

**Package Flutter:**
```yaml
dependencies:
  appwrite: ^10.0.0
```

**Ưu điểm:**
- ✅ Miễn phí hoàn toàn
- ✅ Self-host được
- ✅ Open source
- ✅ Docker deployment dễ dàng

---

### 3. **Back4App** (Parse Server)
- Free tier: 25 requests/giây
- Parse Server open-source
- Database, Authentication, Storage

**Package Flutter:**
```yaml
dependencies:
  parse_server_sdk_flutter: ^4.0.0
```

---

### 4. **Local Storage** (Cho demo đơn giản)
- Lưu dữ liệu trên thiết bị
- Không cần backend
- Dùng cho demo/prototype

**Packages:**
```yaml
dependencies:
  shared_preferences: ^2.2.0  # Key-value storage
  sqflite: ^2.3.0            # SQLite database
  hive: ^2.2.3               # NoSQL local database
```

**Hạn chế:**
- ❌ Không sync giữa thiết bị
- ❌ Không có authentication server
- ❌ Không có cloud storage

---

### 5. **JSON Server** (Cho development)
- Mock REST API
- Chạy local
- Miễn phí 100%

**Package:**
```yaml
dependencies:
  http: ^1.1.0
  dio: ^5.4.0
```

**Hạn chế:**
- ❌ Chỉ cho development
- ❌ Không có authentication
- ❌ Không có real-time

---

## 📊 So sánh nhanh

| Giải pháp | Miễn phí | Authentication | Database | Storage | Real-time |
|-----------|----------|----------------|----------|---------|-----------|
| **Firebase** | ✅ (có giới hạn) | ✅ | ✅ | ✅ | ✅ |
| **Supabase** | ✅ (1GB) | ✅ | ✅ (PostgreSQL) | ✅ | ✅ |
| **Appwrite** | ✅ (self-host) | ✅ | ✅ | ✅ | ✅ |
| **Back4App** | ✅ (25 req/s) | ✅ | ✅ | ✅ | ✅ |
| **Local Storage** | ✅ | ❌ | ✅ (local) | ✅ (local) | ❌ |

---

## 💡 Khuyến nghị

### Cho bài tập/learning:
1. **Firebase** - Dễ setup, tài liệu nhiều
2. **Supabase** - Miễn phí tốt, PostgreSQL
3. **Local Storage** - Không cần internet

### Cho production nhỏ:
1. **Supabase** - Free tier tốt
2. **Appwrite** - Self-host miễn phí
3. **Firebase** - Nếu trong free tier

### Cho demo/prototype:
1. **Local Storage** (Hive/SQLite)
2. **JSON Server** (development)

---

## 🚀 Chuyển từ Firebase sang Supabase

Nếu muốn chuyển, tôi có thể giúp:
1. Setup Supabase project
2. Cập nhật code để dùng Supabase
3. Migration data (nếu cần)

**Bạn muốn thử giải pháp nào?**

