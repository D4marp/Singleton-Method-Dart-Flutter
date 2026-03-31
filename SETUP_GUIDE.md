## 📱 Singleton Pattern Flutter App - Setup & Running Guide

---

## ✅ Project Setup Completed

Project Flutter telah berhasil dibuat dan dikonfigurasi dengan dependencies untuk Singleton Pattern Demo Application.

### 📦 Project Structure

```
singleton method/
└── app_management/
    ├── lib/
    │   ├── main.dart                      # Entry point & routing setup
    │   ├── models/
    │   │   └── user_model.dart           # User data model
    │   ├── services/
    │   │   └── auth_service.dart         # ⭐ SINGLETON IMPLEMENTATION
    │   └── screens/
    │       ├── login_screen.dart         # Login UI
    │       ├── signup_screen.dart        # Registration UI
    │       ├── home_screen.dart          # Dashboard after login
    │       ├── profile_screen.dart       # Profile management
    │       └── change_password_screen.dart # Password change
    │
    ├── pubspec.yaml                       # Dependencies configuration
    ├── DOCUMENTATION.md                   # Complete documentation
    └── README.md                          # Auto-generated Flutter README
```

---

## 🎯 Studi Kasus: Authentication Service Singleton

### Core Implementasi (auth_service.dart)

**Singleton Pattern Markers:**
```dart
// 1. Private Constructor - Mencegah new AuthService()
AuthService._privateConstructor();

// 2. Static Final Instance - Menyimpan satu-satunya instance
static final AuthService _instance = 
    AuthService._privateConstructor();

// 3. Factory Constructor - Mengembalikan instance yang sama
factory AuthService() {
  return _instance;
}
```

### Main Features Implemented

✅ **Authentication**
- Login dengan username & password
- Sign up untuk user baru
- Logout dengan session clearing
- Remember me functionality

✅ **Session Management**
- Persistent session storage (SharedPreferences)
- Access & refresh token management
- Login time tracking
- Session duration calculation
- Token validity verification

✅ **Profile Management**
- View user information
- Update profile (full name, photo)
- Change password
- View account details

✅ **Security**
- Password validation
- Email format validation
- Token expiry checking
- Secure local storage

---

## 🚀 Cara Menjalankan Aplikasi

### 1. Ensure Flutter & Dependencies Ready

```bash
cd /Users/HCMPublic/Kuliah/Design\ Pattern/singleton\ method/app_management

# Check flutter setup
flutter doctor

# Get dependencies (already done)
flutter pub get
```

### 2. Run the Application

```bash
# Run on iOS simulator (macOS)
flutter run -d iPhone

# Or run on connected device
flutter run
```

### 3. Default Test Credentials

```
Username: damar
Password: password123

(Or create new account with Sign Up)
```

---

## 📋 File-by-File Breakdown

### 1. `lib/main.dart` - Entry Point
- Initializes AuthService singleton
- Sets up routing for all screens
- Determines initial screen based on login status

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final authService = AuthService();
  await authService.initialize();
  
  runApp(const MyApp());
}
```

### 2. `lib/models/user_model.dart` - Data Model
- User data structure
- Serialization/Deserialization
- Copy with functionality

```dart
class User {
  final String id, username, email, fullName;
  final DateTime createdAt;
  // ... methods for toMap(), fromMap(), copyWith()
}
```

### 3. `lib/services/auth_service.dart` - ⭐ CORE SINGLETON
- Singleton Login/Logout
- Session persistence
- Token management
- Profile updates

```dart
class AuthService {
  AuthService._privateConstructor();
  static final AuthService _instance = AuthService._privateConstructor();
  factory AuthService() => _instance;
  
  // Authentication methods
  Future<bool> login({...})
  Future<void> logout() async {...}
  Future<bool> signUp({...})
  Future<bool> updateProfile({...})
  Future<bool> changePassword({...})
  Future<bool> refreshToken() async {...}
  
  // Session info methods
  bool get isLoggedIn => _currentUser != null && _accessToken != null;
  bool isTokenValid() {...}
  Map<String, dynamic> getSessionInfo() {...}
}
```

### 4. UI Screens

#### `login_screen.dart`
- Username & password input
- Remember me checkbox
- Link to sign up
- Error message display
- Test credentials info

#### `signup_screen.dart`
- Full name, username, email, password fields
- Password confirmation
- Validation feedback
- Back to login link

#### `home_screen.dart`
- Welcome message with user name
- User information cards
- Session information expandable
- Action buttons (Edit Profile, Refresh Token, Logout)
- Singleton pattern explanation

#### `profile_screen.dart`
- Profile picture placeholder
- Username & email display (read-only)
- Full name editing
- Change password button
- Account details

#### `change_password_screen.dart`
- Current password input
- New password input
- Password confirmation
- Validation & error messages
- Password requirements info

---

## 🎓 Pembelajaran: Singleton Pattern dalam Flutter

### Konsep Kunci

**Singleton memastikan:**
1. ✅ Hanya 1 instance dari AuthService di seluruh apps
2. ✅ Semua screen mengakses data user yang SAMA
3. ✅ Session konsisten tanpa duplikasi
4. ✅ Resource efficient (memory, CPU)
5. ✅ Easy to debug & maintain

### Verifikasi Singleton

```dart
// Di aplikasi
final auth1 = AuthService();
final auth2 = AuthService();
final auth3 = AuthService();

// Semua adalah object yang sama:
print(identical(auth1, auth2)); // true
print(identical(auth2, auth3)); // true
```

### Real-World Benefits

| Aspect | Before (Multiple Instances) | After (Singleton) |
|--------|---------------------------|-------------------|
| Memory | 3 connections per screen | 1 connection |
| Data Consistency | Might be different | Always same |
| Performance | Slower | Faster |
| Debugging | Hard | Easy |
| Code Clarity | Complex | Clean |

---

## 📲 Test Scenarios

### Scenario 1: Basic Login & Logout
1. Run app (redirect to LoginScreen)
2. Enter username: `damar`, password: `password123`
3. Click Login
4. Verify HomeScreen shows user info
5. Click Logout and confirm
6. Back to LoginScreen

### Scenario 2: Sign Up New User
1. At LoginScreen, click "Sign Up"
2. Fill form dengan:
   - Full Name: Your Name
   - Username: yourname
   - Email: yourname@example.com
   - Password: secure123
   - Confirm: secure123
3. Click Sign Up
4. Auto-redirect to HomeScreen
5. Verify data ditampilkan correctlyี

### Scenario 3: Remember Me
1. At LoginScreen, check "Remember me"
2. Login dengan credentials
3. Kill app (close completely)
4. Reopen app
5. Should auto-redirect to HomeScreen (session restored!)

### Scenario 4: Verify Singleton
1. At HomeScreen, expand "Session Information"
2. Check that data persists across screen navigation
3. Go to Profile, back to Home
4. Session data tetap sama (same instance being used)

### Scenario 5: Update Profile
1. From HomeScreen, click "Edit Profile"
2. Change full name to "Updated Name"
3. Click "Update Profile"
4. Success message shown
5. Back to Home - verify updated name displayed

### Scenario 6: Refresh Token
1. At HomeScreen, click "Refresh Token"
2. Confirm action
3. Token berhasil di-refresh
4. Session info updated (new token value)

---

## 🔧 Dependencies Used

```yaml
# pubspec.yaml
dependencies:
  flutter: sdk: flutter
  shared_preferences: ^2.0.15  # Local storage (session persistence)
  intl: ^0.19.0                # Internationalization formatting
  cupertino_icons: ^1.0.8      # iOS style icons
```

---

## 📚 Learning Resources & Next Steps

### Untuk lebih memahami Singleton:

1. **Read Documentation**
   - [DOCUMENTATION.md](./DOCUMENTATION.md) - Penjelasan lengkap
   - [README.md](./README.md) - Overview project

2. **Study Implementation**
   - Focus on `lib/services/auth_service.dart`
   - Understand private constructor usage
   - Analyze factory pattern implementation

3. **Advanced Topics**
   - Lazy initialization patterns
   - Thread safety in Singleton
   - Testing Singleton classes
   - Dependency injection vs Singleton

4. **Real-World Extensions**
   - Add biometric authentication
   - Implement email verification
   - Add 2FA support
   - Social media login integration
   - JWT token handling

---

## ✨ Key Takeaways

### Singleton Pattern Advantages
✅ Resource efficiency
✅ Global access point
✅ Data consistency
✅ Controlled initialization
✅ Easy maintenance

### When to Use Singleton
- Database connections ✅
- Authentication services ✅
- Logger instances ✅
- Configuration managers ✅
- API clients ✅

### When to Avoid
- Testing becomes difficult ❌
- Unnecessary global state ❌
- Multiple instances needed ❌

---

## 🎯 Checklist: Project Status

- ✅ Flutter project created
- ✅ Dependencies configured (shared_preferences, intl)
- ✅ Singleton AuthService implemented
- ✅ User model created
- ✅ All screens implemented (Login, SignUp, Home, Profile, ChangePassword)
- ✅ Routing setup in main.dart
- ✅ Session persistence implemented
- ✅ Documentation completed
- ✅ Ready to run! 🚀

---

## 🚀 Ready to Run!

```bash
cd app_management
flutter run
```

**App will:**
1. ✅ Load previous session if available
2. ✅ Redirect to LoginScreen if not logged in
3. ✅ Redirect to HomeScreen if logged in
4. ✅ Maintain Singleton session across all screens
5. ✅ Persist data locally

---

## 💡 Tips for Understanding

1. **Trace the Singleton:**
   - Open `lib/services/auth_service.dart`
   - Find private constructor `_privateConstructor()`
   - Find static instance
   - Find factory constructor

2. **Test the Singleton:**
   - Create multiple `AuthService()` instances
   - Use `identical()` to verify sameness
   - Change data in one instance
   - Verify change in another instance

3. **Follow Session Flow:**
   - Login → AuthService stores user
   - Navigate screens → Same user data
   - Logout → Clear all data
   - Reopen → Restore from storage (if Remember Me)

4. **Debug Print Statements:**
   - Check console output for auth events
   - Each operation prints status (✓ or ✗)
   - Follow the flow in real-time

---

## 📞 Questions?

Refer to:
- **DOCUMENTATION.md** - Complete explanation
- **auth_service.dart** - Implementation details
- **main.dart** - Routing & setup logic
- **Each screen file** - UI & usage examples

---

**Created by:** Damar Galih Aji Pradana  
**Date:** 29 Maret 2026  
**Subject:** Design Pattern - Singleton Method Implementation
