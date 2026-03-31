# 📌 SINGLETON PATTERN - QUICK REFERENCE CARD

## 🎯 Definition
**Singleton** adalah design pattern yang memastikan sebuah class memiliki **hanya satu instance** dan menyediakan **global access point** untuk instance tersebut.

---

## 🏗️ Structure

```dart
class Singleton {
  // ❌ STEP 1: NO PUBLIC CONSTRUCTOR
  // ✅ Private constructor
  Singleton._privateConstructor();

  // ❌ STEP 2: STORE INSTANCE
  // ✅ Static final instance
  static final Singleton _instance = 
      Singleton._privateConstructor();

  // ❌ STEP 3: PROVIDE ACCESS
  // ✅ Factory constructor
  factory Singleton() {
    return _instance;
  }
}
```

---

## ✅ Usage Pattern

```dart
// ❌ CANNOT DO (Private Constructor)
// final s = Singleton();  // ERROR!

// ✅ CORRECT WAY (Factory Constructor)
final s1 = Singleton();
final s2 = Singleton();

// ✅ VERIFICATION (Same Instance)
print(identical(s1, s2)); // true
```

---

## 🔐 AuthService Singleton (Our Case Study)

### Implementation Essence
```dart
class AuthService {
  // 1️⃣ PRIVATE CONSTRUCTOR
  AuthService._privateConstructor();

  // 2️⃣ STATIC INSTANCE
  static final AuthService _instance =
      AuthService._privateConstructor();

  // 3️⃣ FACTORY METHOD
  factory AuthService() {
    return _instance;
  }

  // 4️⃣ STATE (One for entire app)
  User? _currentUser;
  String? _accessToken;

  // 5️⃣ METHODS
  Future<bool> login(...) async { ... }
  Future<void> logout() async { ... }
}
```

### Real-World Comparison

| Aspect | Without Singleton | With Singleton |
|--------|-------------------|---|
| **Instances** | 3 different | 1 same |
| **User Data** | Different values | Always same |
| **Memory** | 3x allocation | 1x allocation |
| **Consistency** | ❌ Problematic | ✅ Guaranteed |
| **Code** | ❌ Complex | ✅ Simple |

---

## 📱 Usage in Flutter

### Setup (main.dart)
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Singleton
  final authService = AuthService();
  await authService.initialize();
  
  runApp(const MyApp());
}
```

### Usage in Screens
```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Get Singleton instance (same everywhere!)
    final authService = AuthService();
    
    return Scaffold(
      body: Text('Welcome, ${authService.currentUser?.name}'),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Same instance!
    final authService = AuthService();
    
    return Scaffold(
      body: Text('Email: ${authService.currentUser?.email}'),
    );
  }
}
```

---

## ✨ Key Principles

### 1. Single Responsibility
```
AuthService (Singleton)
├─ Login/Logout
├─ Session Management
├─ Token Handling
└─ Data Persistence
```

### 2. Global Access
```
Any screen/service can use:
final auth = AuthService();
// Same instance guaranteed!
```

### 3. State Consistency
```
All screens see same:
- Current User
- Access Token
- Login Status
- Session Data
```

---

## 🎯 When to Use

### ✅ USE SINGLETON FOR:
- Database connections
- API clients
- Logger services
- Authentication systems
- Configuration managers
- Shared resources

### ❌ AVOID SINGLETON WHEN:
- Multiple instances needed
- Testing becomes difficult
- No global state needed
- Unnecessary coupling desired

---

## 🚀 Initialization Pattern

```dart
// Pattern 1: Eager Initialization (Used Here)
class AuthService {
  static final AuthService _instance = 
      AuthService._privateConstructor();
  // Instance created immediately when app loads
}

// Pattern 2: Lazy Initialization
class AuthService {
  static AuthService? _instance;
  
  factory AuthService() {
    _instance ??= AuthService._privateConstructor();
    return _instance!;
  }
  // Instance created only when first accessed
}
```

---

## 🔍 Verify Singleton

```dart
// Test Singleton equality
final auth1 = AuthService();
final auth2 = AuthService();
final auth3 = AuthService();

print(identical(auth1, auth2)); // true
print(identical(auth2, auth3)); // true
print(auth1 == auth2);          // true

// Same memory address
print(auth1.hashCode == auth2.hashCode); // true
```

---

## 📊 Data Flow

```
┌─────────────────────────────────────────┐
│  App Start                              │
└──────────────┬──────────────────────────┘
               │
      ┌────────▼────────┐
      │ AuthService()   │
      │ (First call)    │
      └────────┬────────┘
               │
      ┌────────▼──────────────────────┐
      │ Factory checks Singleton      │
      │                               │
      │ _instance already exists? ❌  │
      │ → Create instance             │
      │ → Return & cache it           │
      └────────┬──────────────────────┘
               │
      ┌────────▼──────────────────────┐
      │ HomeScreen: AuthService()     │
      │                               │
      │ Factory checks Singleton      │
      │                               │
      │ _instance already exists? ✅  │
      │ → Return cached instance      │
      └────────┬──────────────────────┘
               │
      ┌────────▼──────────────────────┐
      │ ProfileScreen: AuthService()  │
      │                               │
      │ Factory checks Singleton      │
      │                               │
      │ _instance already exists? ✅  │
      │ → Return same instance        │
      └────────┬──────────────────────┘
               │
          ┌────▼─────┐
          │ All data │
          │ SAME! ✓  │
          └──────────┘
```

---

## 💾 Session Persistence Example

```dart
class AuthService {
  // Load from storage
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    
    final userJson = _prefs.getString('user_session');
    if (userJson != null) {
      _currentUser = User.fromMap(jsonDecode(userJson));
      print('✓ Session restored');
    }
  }
  
  // Save to storage
  Future<void> _saveSessionToStorage() async {
    await _prefs.setString(
      'user_session',
      jsonEncode(_currentUser!.toMap()),
    );
  }
}
```

---

## 🔄 Lifecycle

```
┌─────────────────────────────────────────────┐
│ 1. APP START                                │
│    └─ AuthService.initialize()              │
│       └─ Load from SharedPreferences        │
├─────────────────────────────────────────────┤
│ 2. User Interaction                         │
│    ├─ Login      → Save to preferences      │
│    ├─ Logout     → Clear preferences        │
│    ├─ Profile    → Update & save            │
│    └─ Token      → Refresh & save           │
├─────────────────────────────────────────────┤
│ 3. Navigation                               │
│    ├─ All screens access same instance      │
│    ├─ Data stays synchronized               │
│    └─ User experience seamless              │
├─────────────────────────────────────────────┤
│ 4. APP CLOSE                                │
│    └─ Session saved in SharedPreferences    │
│       └─ Auto-restored on next app launch   │
└─────────────────────────────────────────────┘
```

---

## 🔐 Security Considerations

```dart
// ✅ Safe Operations
class AuthService {
  User? get currentUser => _currentUser;     // Read-only
  String? get accessToken => _accessToken;   // Read-only  
  bool get isLoggedIn => _currentUser != null; // Check status
  
  // Controlled mutation
  Future<bool> logout() async {
    _currentUser = null;
    _accessToken = null;
    await _prefs.clear(); // Secure cleanup
    return true;
  }
}
```

---

## 🎓 Test Scenarios

### Scenario 1: Multiple Screen Access
```
HomeScreen.build()
  └─ AuthService() → Instance A

ProfileScreen.build()
  └─ AuthService() → Instance A (same!)

SettingsScreen.build()
  └─ AuthService() → Instance A (same!)

// All screens work with SAME data! ✓
```

### Scenario 2: Data Update Propagation
```
HomeScreen updates user name
  └─ authService.updateProfile("New Name")

ProfileScreen rebuilds
  └─ authService.currentUser.fullName
  └─ Shows "New Name" ✓ (Same instance!)
```

### Scenario 3: Session Persistence
```
App Session 1: Login → Save to device

Kill App

App Session 2: Startup → Load from device → Auto-login ✓
```

---

## 📋 Implementation Checklist

- ✅ Private constructor (`_privateConstructor()`)
- ✅ Static final instance (`static final _instance`)
- ✅ Factory constructor (`factory AuthService()`)
- ✅ State variables marked private (`_currentUser`)
- ✅ Public getters for state access (`get currentUser`)
- ✅ Controlled mutations (methods like `login()`)
- ✅ Cleanup methods (`logout()`, `clearAllData()`)
- ✅ Initialization method (`initialize()`)
- ✅ Documentation & comments
- ✅ Error handling

---

## 🚀 Quick Start

### Copy This Template
```dart
class MyService {
  // 1. Private constructor
  MyService._privateConstructor();
  
  // 2. Static instance
  static final MyService _instance = 
      MyService._privateConstructor();
  
  // 3. Factory
  factory MyService() {
    return _instance;
  }
  
  // 4. Your methods here
  void doSomething() { }
}
```

### Use It Anywhere
```dart
final service = MyService();
service.doSomething();
```

---

## ⚠️ Common Mistakes

| ❌ Wrong | ✅ Correct |
|---------|-----------|
| `MyClass()` | `factory MyClass()` |
| `public` constructor | `private` constructor |
| Static variable only | Static + Factory |
| No state management | Proper encapsulation |
| Global mutable state | Controlled access |

---

## 📚 References in Project

- **Implementation:** `lib/services/auth_service.dart`
- **Usage:** All `lib/screens/*.dart` files
- **Initialization:** `lib/main.dart`
- **Documentation:** `DOCUMENTATION.md`
- **Setup Guide:** `SETUP_GUIDE.md`

---

## 🎉 Summary

```
SINGLETON PATTERN = ONE INSTANCE, EVERYONE USES IT

Pattern:
├─ Private Constructor
├─ Static Final Instance
└─ Factory Method

Benefits:
├─ Resource Efficient
├─ Data Consistent
├─ Easy to Maintain
└─ Global Access

Implementation:
├─ 3 Key Components
├─ Simple to Code
└─ Powerful in Practice
```

---

**Print this card & keep it handy! 📌**
