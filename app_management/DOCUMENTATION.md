# Singleton Pattern - Authentication Service & Session Manager
## Studi Kasus Implementasi Singleton Pattern dalam Flutter

---

## 📋 Daftar Isi
1. [Ringkasan Singkat](#ringkasan-singkat)
2. [Penjelasan Singleton Pattern](#penjelasan-singleton-pattern)
3. [Studi Kasus: Authentication Service](#studi-kasus-authentication-service)
4. [Struktur Project](#struktur-project)
5. [Fitur Utama](#fitur-utama)
6. [Cara Menggunakan](#cara-menggunakan)
7. [Keuntungan & Kekurangan](#keuntungan--kekurangan)
8. [Test Credentials](#test-credentials)

---

## 📌 Ringkasan Singkat

**Singleton Pattern** adalah design pattern yang memastikan hanya ada **satu instance** dari sebuah class selama aplikasi berjalan, dan menyediakan **global access point** untuk mengaksesnya.

**Studi Kasus:** Authentication Service & Session Manager digunakan untuk mengelola:
- ✅ User Login & Logout
- ✅ User Registration (Sign Up)
- ✅ Session Management
- ✅ Token Management
- ✅ Profile Management
- ✅ Password Change
- ✅ Local Storage Persistence

---

## 🎯 Penjelasan Singleton Pattern

### Apa itu Singleton Pattern?

Singleton adalah design pattern yang membatasi instantiasi class menjadi **hanya satu object**. Ini berguna ketika kita perlu:
- **Exact one instance** dari sebuah class
- **Controlled access** ke instance tersebut
- **Lazy initialization** (hanya dibuat saat dibutuhkan)

### Karakteristik Singleton

```dart
class AuthService {
  // 1. Private Constructor - Cegah instantiasi langsung
  AuthService._privateConstructor();

  // 2. Static Final Instance - Simpan instance unik
  static final AuthService _instance = 
      AuthService._privateConstructor();

  // 3. Factory Constructor - Return instance yang sama
  factory AuthService() {
    return _instance;
  }
}
```

### Bagan Singleton Pattern

```
┌─────────────────────────────────┐
│   Aplikasi Flutter              │
├─────────────────────────────────┤
│  Screen 1: Home                 │
│  AuthService auth = AuthService()
│           ↓                      │
│  Screen 2: Profile              │
│  AuthService auth = AuthService()
│           ↓                      │
│  Screen 3: Settings             │
│  AuthService auth = AuthService()
│           ↓                      │
│  ┌─────────────────────────────┐ │
│  │  Singleton Instance         │ │
│  │  (Same Object for All)      │ │
│  │                             │ │
│  │  - User Data                │ │
│  │  - Access Token             │ │
│  │  - Refresh Token            │ │
│  │  - Session Info             │ │
│  └─────────────────────────────┘ │
└─────────────────────────────────┘
```

---

## 🔐 Studi Kasus: Authentication Service

### Latar Belakang Masalah

#### ❌ **Tanpa Singleton Pattern:**
```
Problem:
├─ Home Screen membuat instance AuthService A
├─ Profile Screen membuat instance AuthService B  
├─ Settings Screen membuat instance AuthService C
└─ Hasil: 3 instances berbeda dengan data tidak konsisten!
```

#### ✅ **Dengan Singleton Pattern:**
```
Solution:
├─ Home Screen mengakses AuthService
├─ Profile Screen mengakses AuthService (SAMA)
├─ Settings Screen mengakses AuthService (SAMA)
└─ Hasil: 1 instance konsisten untuk semua screen!
```

### Implementasi AuthService Singleton

**File:** `lib/services/auth_service.dart`

```dart
class AuthService {
  // Private constructor
  AuthService._privateConstructor();

  // Singleton instance
  static final AuthService _instance =
      AuthService._privateConstructor();

  // Factory constructor
  factory AuthService() {
    return _instance;
  }

  // State management
  late SharedPreferences _prefs;
  User? _currentUser;
  String? _accessToken;
  bool _isLoggedIn => _currentUser != null && _accessToken != null;
}
```

### Main Features

#### 1️⃣ **Initialization**
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final authService = AuthService();
  await authService.initialize(); // Load session from storage
  
  runApp(const MyApp());
}
```

#### 2️⃣ **Login**
```dart
final authService = AuthService();
final success = await authService.login(
  username: 'damar',
  password: 'password123',
  rememberMe: true,
);
```

#### 3️⃣ **Sign Up**
```dart
final success = await authService.signUp(
  username: 'newuser',
  email: 'user@example.com',
  password: 'secure123',
  fullName: 'New User',
);
```

#### 4️⃣ **Update Profile**
```dart
final success = await authService.updateProfile(
  fullName: 'Updated Name',
  profileImage: null,
);
```

#### 5️⃣ **Change Password**
```dart
final success = await authService.changePassword(
  oldPassword: 'currentpassword',
  newPassword: 'newpassword123',
);
```

#### 6️⃣ **Logout**
```dart
await authService.logout();
```

#### 7️⃣ **Verify Singleton**
```dart
final auth1 = AuthService();
final auth2 = AuthService();

print(identical(auth1, auth2)); // true
```

---

## 📁 Struktur Project

```
app_management/
├── lib/
│   ├── main.dart                    # Entry point & routing
│   ├── models/
│   │   └── user_model.dart          # User data model
│   ├── services/
│   │   └── auth_service.dart        # Singleton AuthService
│   └── screens/
│       ├── login_screen.dart        # Login UI
│       ├── signup_screen.dart       # Sign Up UI
│       ├── home_screen.dart         # Home/Dashboard
│       ├── profile_screen.dart      # Profile Management
│       └── change_password_screen.dart # Password Change
├── pubspec.yaml                     # Dependencies
└── README.md                        # Documentation

Dependencies:
├── shared_preferences: 2.0.15       # Local storage
└── intl: 0.19.0                     # Internationalization
```

---

## ✨ Fitur Utama

### 🔑 Authentication Features
- ✅ Login dengan username & password
- ✅ Sign up untuk user baru
- ✅ Remember me functionality
- ✅ Automatic session restoration
- ✅ Logout dengan session clearing

### 👤 Profile Management
- ✅ View user information
- ✅ Update full name
- ✅ Change password
- ✅ View profile details

### 🔐 Security Features
- ✅ Token management (access & refresh)
- ✅ Session timeout checking
- ✅ Password validation
- ✅ Secure local storage

### 📊 Session Management
- ✅ Track login time
- ✅ Calculate session duration
- ✅ Verify token validity
- ✅ Persistent session storage

---

## 🚀 Cara Menggunakan

### 1. Setup Project
```bash
cd app_management
flutter pub get
```

### 2. Jalankan Aplikasi
```bash
flutter run
```

### 3. Test Login
- **Username:** damar
- **Password:** password123
- **Check:** "Remember me" untuk persistent session

### 4. Verify Singleton
Di Home Screen, sesi akan tetap sama meski navigasi antar screen.

### 5. Implementasi di Project Lain
```dart
// Copy services/auth_service.dart ke project Anda
// Copy models/user_model.dart ke project Anda

// Di main.dart:
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final authService = AuthService();
  await authService.initialize();
  
  runApp(MyApp());
}

// Gunakan di manapun:
final authService = AuthService();
if (authService.isLoggedIn) {
  print('Current user: ${authService.currentUser?.fullName}');
}
```

---

## ✅ Keuntungan Singleton Pattern

### 1. **Resource Efficiency**
```
✅ Hanya 1 database connection
✅ Hanya 1 API client instance
✅ Memory usage minimal
✅ CPU usage optimal
```

### 2. **Data Consistency**
```
✅ User data selalu konsisten
✅ Token data terpusat
✅ Menghindari race conditions
✅ Single source of truth
```

### 3. **Global Access Point**
```
✅ Akses dari manapun tanpa passing parameter
✅ Simplified dependency injection
✅ Clean code architecture
```

### 4. **Controlled Access**
```
✅ Akses terkontrol melalui interface
✅ Encapsulation terjaga
✅ Security termonitor
```

### 5. **Easy Maintenance**
```
✅ State management terpusat
✅ Debugging lebih mudah
✅ Lifecycle management terstruktur
```

---

## ⚠️ Kekurangan & Solusi

| Kekurangan | Solusi |
|-----------|--------|
| **Sulit untuk Testing** | Gunakan mock atau abstraction |
| **Global State** | Document dengan baik, gunakan bijak |
| **Tight Coupling** | Implementasikan interface |
| **Thread Issues** | Dart sudah thread-safe dengan factory |
| **Memory Leaks** | Implement proper cleanup methods |

---

## 📊 Comparison: With vs Without Singleton

### ❌ Without Singleton
```dart
class AuthService {
  Database? database;
  
  AuthService() {
    // Initialize setiap kali dibuat
    database = Database();
  }
}

// Usage
final auth1 = AuthService(); // Instance 1
final auth2 = AuthService(); // Instance 2 (berbeda!)
final auth3 = AuthService(); // Instance 3 (berbeda!)

// Problem: 3 different connections!
```

### ✅ With Singleton
```dart
class AuthService {
  static final AuthService _instance = AuthService._();
  
  factory AuthService() => _instance;
  AuthService._();
}

// Usage
final auth1 = AuthService(); // Instance
final auth2 = AuthService(); // Same instance
final auth3 = AuthService(); // Same instance

// Benefit: All access same instance!
```

---

## 💾 Test Credentials

### Default Test User
```
Username: damar
Password: password123
Email:    damar@example.com
Full Name: DAMAR
```

### Atau Buat User Baru
- Gunakan tombol "Sign Up"
- Isi semua field yang required
- Password minimum 6 karakter

---

## 📚 Use Cases untuk Singleton Pattern

### ✅ Cocok untuk:
1. **Database Connections** - Satu koneksi untuk seluruh app
2. **Logger Instances** - Logging terpusat
3. **Configuration Manager** - Config global
4. **API Clients** - HTTP client terpusat
5. **Authentication Service** - Session management
6. **Shared Preferences** - Data persistence
7. **Device Sensors** - GPS, Camera, Contact

### ❌ Hindari untuk:
1. Saat tidak ada alasan khusus untuk global state
2. Ketika multiple instances sebenarnya diperlukan
3. Dependency dengan circular references
4. Services yang sering berubah state

---

## 🔄 Flow Diagram Aplikasi

```
┌─────────────────────────────────────┐
│        App Start                    │
├─────────────────────────────────────┤
│  1. AuthService.initialize()        │
│     - Load session from storage     │
│     - Check login status            │
├─────────────────────────────────────┤
│  2. Check isLoggedIn?               │
├──────────────┬──────────────────────┤
│              │                      │
│          YES │ NO                   │
│              │                      │
│              ↓                      ↓
│        HomeScreen          LoginScreen
│              │                      │
│    ┌─────────┤                      │
│    │         │                      │
│    ├─────────┼──────────────────────┤
│    │         │                      │
│    ↓ Profile │ Logout              ↓
│    │    Auth←─────────────────────→ Password
│    │    Service (Singleton)         │
│    │ (SESSION @                     │
│    └────────────────────────────────┘
```

---

## 🎓 Kesimpulan

**Singleton Pattern** adalah pattern yang sangat berguna untuk mengelola resources dan state yang harus terpusat dalam aplikasi. Dalam konteks Authentication Service, Singleton memastikan:

1. ✅ Hanya satu session aktif per aplikasi
2. ✅ Session data selalu konsisten
3. ✅ Resource usage optimal
4. ✅ Global access point yang aman
5. ✅ Easy to maintain dan debug

Implementasi ini menunjukkan bagaimana Singleton Pattern diterapkan dalam real-world Flutter application dengan best practices.

---

## 📖 File Documentation

### `lib/services/auth_service.dart`
- Implementation Singleton Pattern
- CRUD operations untuk authentication
- Session & token management
- Local storage integration

### `lib/screens/login_screen.dart`
- Login UI dengan form validation
- Remember me functionality
- Error handling

### `lib/screens/signup_screen.dart`
- User registration form
- Email & password validation
- Auto login setelah registration

### `lib/screens/home_screen.dart`
- Dashboard dengan user info
- Session information display
- Action buttons

### `lib/screens/profile_screen.dart`
- Profile management
- Update full name
- Change password access

### `lib/screens/change_password_screen.dart`
- Password change form
- Password validation
- Security requirements

---

## 👨‍💻 Developer Info

**Nama:** Damar Galih Aji Pradana  
**NIM:** 3125640002  
**Subject:** Design Pattern - Singleton Method  
**Tahun:** 2026

---

## 📞 Support & Questions

Untuk pertanyaan atau masalah, silakan review:
- Implementasi Singleton di `auth_service.dart`
- Flow di `main.dart` untuk routing
- Dokumentasi di file-file screen

---

**Happy Coding! 🚀**
