import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';

/// ============================================================
/// SINGLETON PATTERN - Authentication Service & Session Manager
/// ============================================================
/// 
/// Studi Kasus: Authentication Service digunakan untuk mengelola
/// authentikasi pengguna, session management, dan user profile
/// dalam aplikasi Flutter.
/// 
/// Alasan menggunakan Singleton:
/// 1. Hanya ada satu instance auth service di seluruh aplikasi
/// 2. Semua halaman perlu akses ke session user
/// 3. Mencegah multiple login sessions
/// 4. Menjaga data user tetap konsisten
/// 5. Menghemat resources memory

class AuthService {
  // Private constructor - mencegah instantiasi dari luar
  AuthService._privateConstructor();

  // Singleton instance
  static final AuthService _instance =
      AuthService._privateConstructor();

  // Factory constructor - mengembalikan instance yang sama
  factory AuthService() {
    return _instance;
  }

  // Internal state
  late SharedPreferences _prefs;
  User? _currentUser;
  String? _accessToken;
  String? _refreshToken;
  bool _isInitialized = false;

  // Getters
  User? get currentUser => _currentUser;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  bool get isLoggedIn => _currentUser != null && _accessToken != null;
  bool get isInitialized => _isInitialized;

  /// Inisialisasi AuthService (harus dipanggil pertama kali aplikasi run)
  Future<void> initialize() async {
    if (_isInitialized) return; // Prevent double initialization

    _prefs = await SharedPreferences.getInstance();
    await _loadSessionFromStorage();
    _isInitialized = true;
    print('✓ AuthService initialized');
  }

  /// Load session dari local storage
  Future<void> _loadSessionFromStorage() async {
    try {
      final userJson = _prefs.getString('user_session');
      final accessToken = _prefs.getString('access_token');
      final refreshToken = _prefs.getString('refresh_token');

      if (userJson != null && accessToken != null) {
        _currentUser = User.fromMap(jsonDecode(userJson));
        _accessToken = accessToken;
        _refreshToken = refreshToken;
        print('✓ Session restored from storage');
      }
    } catch (e) {
      print('✗ Error loading session: $e');
    }
  }

  /// LOGIN - Simulasi login ke server
  /// Dalam aplikasi real, ini akan melakukan API call ke backend
  Future<bool> login({
    required String username,
    required String password,
    bool rememberMe = false,
  }) async {
    try {
      // Simulasi API call ke server
      print('🔄 Logging in as $username...');
      await Future.delayed(const Duration(seconds: 2));

      // Validasi (simplified)
      if (username.isEmpty || password.isEmpty) {
        print('✗ Username and password required');
        return false;
      }

      if (password.length < 6) {
        print('✗ Password must be at least 6 characters');
        return false;
      }

      // Simulasi response dari server
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        username: username,
        email: '$username@example.com',
        fullName: username.replaceAll('.', ' ').toUpperCase(),
        profileImage: null,
        createdAt: DateTime.now(),
      );

      // Generate tokens (simulasi)
      _accessToken = 'access_token_${DateTime.now().millisecondsSinceEpoch}';
      _refreshToken = 'refresh_token_${DateTime.now().millisecondsSinceEpoch}';
      _currentUser = user;

      // Save to storage jika remember me = true
      if (rememberMe) {
        await _saveSessionToStorage();
      }

      print('✓ Login successful for ${user.username}');
      return true;
    } catch (e) {
      print('✗ Login failed: $e');
      return false;
    }
  }

  /// LOGOUT - Hapus session
  Future<void> logout() async {
    try {
      print('🔄 Logging out...');

      // Clear semua data
      _currentUser = null;
      _accessToken = null;
      _refreshToken = null;

      // Clear shared preferences
      await _prefs.remove('user_session');
      await _prefs.remove('access_token');
      await _prefs.remove('refresh_token');
      await _prefs.remove('login_time');

      print('✓ Logout successful');
    } catch (e) {
      print('✗ Logout failed: $e');
    }
  }

  /// SIGN UP - Register user baru
  Future<bool> signUp({
    required String username,
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      print('🔄 Registering new user...');
      await Future.delayed(const Duration(seconds: 2));

      // Validasi
      if (username.isEmpty || email.isEmpty || password.isEmpty) {
        print('✗ All fields are required');
        return false;
      }

      if (!email.contains('@')) {
        print('✗ Invalid email format');
        return false;
      }

      if (password.length < 6) {
        print('✗ Password must be at least 6 characters');
        return false;
      }

      // Create user baru
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        username: username,
        email: email,
        fullName: fullName,
        createdAt: DateTime.now(),
      );

      _currentUser = user;
      _accessToken = 'access_token_${DateTime.now().millisecondsSinceEpoch}';
      _refreshToken = 'refresh_token_${DateTime.now().millisecondsSinceEpoch}';

      // Auto save session
      await _saveSessionToStorage();

      print('✓ Registration successful for $username');
      return true;
    } catch (e) {
      print('✗ Registration failed: $e');
      return false;
    }
  }

  /// UPDATE PROFILE - Update data user
  Future<bool> updateProfile({
    required String fullName,
    String? profileImage,
  }) async {
    if (_currentUser == null) {
      print('✗ No user logged in');
      return false;
    }

    try {
      print('🔄 Updating profile...');
      await Future.delayed(const Duration(seconds: 1));

      _currentUser = _currentUser!.copyWith(
        fullName: fullName,
        profileImage: profileImage,
      );

      await _saveSessionToStorage();
      print('✓ Profile updated');
      return true;
    } catch (e) {
      print('✗ Update profile failed: $e');
      return false;
    }
  }

  /// CHANGE PASSWORD - Ubah password user
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    if (_currentUser == null) {
      print('✗ No user logged in');
      return false;
    }

    try {
      print('🔄 Changing password...');
      await Future.delayed(const Duration(seconds: 1));

      if (newPassword.length < 6) {
        print('✗ New password must be at least 6 characters');
        return false;
      }

      // Simulasi verify old password
      // Dalam aplikasi real, ini akan verify dengan server

      print('✓ Password changed successfully');
      return true;
    } catch (e) {
      print('✗ Change password failed: $e');
      return false;
    }
  }

  /// REFRESH TOKEN - Refresh access token
  Future<bool> refreshAccessToken() async {
    if (_refreshToken == null) {
      print('✗ No refresh token available');
      return false;
    }

    try {
      print('🔄 Refreshing access token...');
      await Future.delayed(const Duration(seconds: 1));

      _accessToken = 'access_token_${DateTime.now().millisecondsSinceEpoch}';
      await _saveSessionToStorage();

      print('✓ Access token refreshed');
      return true;
    } catch (e) {
      print('✗ Refresh token failed: $e');
      return false;
    }
  }

  /// SAVE SESSION - Simpan session ke local storage
  Future<void> _saveSessionToStorage() async {
    if (_currentUser == null || _accessToken == null) return;

    try {
      await _prefs.setString(
        'user_session',
        jsonEncode(_currentUser!.toMap()),
      );
      await _prefs.setString('access_token', _accessToken!);
      if (_refreshToken != null) {
        await _prefs.setString('refresh_token', _refreshToken!);
      }
      await _prefs.setString(
        'login_time',
        DateTime.now().toIso8601String(),
      );
      print('✓ Session saved to storage');
    } catch (e) {
      print('✗ Error saving session: $e');
    }
  }

  /// GET LOGIN TIME - Dapatkan waktu login terakhir
  DateTime? getLoginTime() {
    final loginTimeStr = _prefs.getString('login_time');
    if (loginTimeStr != null) {
      return DateTime.parse(loginTimeStr);
    }
    return null;
  }

  /// GET SESSION DURATION - Hitung durasi session
  Duration? getSessionDuration() {
    final loginTime = getLoginTime();
    if (loginTime != null) {
      return DateTime.now().difference(loginTime);
    }
    return null;
  }

  /// VERIFY TOKEN - Cek apakah token masih valid
  bool isTokenValid() {
    if (_accessToken == null) return false;

    final loginTime = getLoginTime();
    if (loginTime == null) return false;

    // Simulasi token expire dalam 1 jam
    const tokenExpiryDuration = Duration(hours: 1);
    final sessionDuration = DateTime.now().difference(loginTime);

    return sessionDuration < tokenExpiryDuration;
  }

  /// FORCE LOGOUT - Logout tanpa confirm
  Future<void> forceLogout() async {
    await logout();
  }

  /// GET SESSION INFO - Get informasi session yang lengkap
  Map<String, dynamic> getSessionInfo() {
    return {
      'isLoggedIn': isLoggedIn,
      'currentUser': _currentUser?.toMap(),
      'accessToken': _accessToken,
      'loginTime': getLoginTime(),
      'sessionDuration': getSessionDuration(),
      'isTokenValid': isTokenValid(),
    };
  }

  /// CLEAR ALL DATA - Clear semua data (untuk development)
  Future<void> clearAllData() async {
    await _prefs.clear();
    _currentUser = null;
    _accessToken = null;
    _refreshToken = null;
    print('✓ All data cleared');
  }
}
