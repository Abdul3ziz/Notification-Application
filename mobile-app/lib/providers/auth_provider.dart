import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:twitter_login/twitter_login.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';
import '../utils/exceptions.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final ApiService _apiService = ApiService.instance;
  final StorageService _storage = StorageService.instance;
  final NotificationService _notificationService = NotificationService.instance;

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> initialize() async {
    _setLoading(true);
    try {
      final token = await _storage.getAuthToken();
      if (token != null) {
        await _loadUserProfile();
      }
    } catch (e) {
      _setError('Failed to initialize auth');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithEmail(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      // Login with Firebase
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Get Firebase token
      final firebaseToken = await credential.user?.getIdToken();
      if (firebaseToken == null) throw AuthException('Failed to get token');

      // Login with backend
      final response = await _apiService.login(email, password);
      await _storage.saveAuthToken(response['token']);
      await _storage.saveUserId(response['user']['id']);

      _user = UserModel.fromJson(response['user']);

      // Update FCM token
      await _updateFCMToken();

      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _setError(_getFirebaseErrorMessage(e));
      rethrow;
    } catch (e) {
      _setError('Login failed');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> registerWithEmail(
    String email,
    String password,
    String displayName,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      // Register with Firebase
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(displayName);

      // Register with backend
      final response = await _apiService.register(email, password, displayName);
      await _storage.saveAuthToken(response['token']);
      await _storage.saveUserId(response['user']['id']);

      _user = UserModel.fromJson(response['user']);

      // Update FCM token
      await _updateFCMToken();

      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _setError(_getFirebaseErrorMessage(e));
      rethrow;
    } catch (e) {
      _setError('Registration failed');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithGoogle() async {
    _setLoading(true);
    _clearError();

    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        _setLoading(false);
        return; // User cancelled
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _firebaseAuth.signInWithCredential(credential);

      // Login with backend
      final response = await _apiService.socialLogin(
        'google',
        googleAuth.idToken!,
      );
      await _storage.saveAuthToken(response['token']);
      await _storage.saveUserId(response['user']['id']);

      _user = UserModel.fromJson(response['user']);

      await _updateFCMToken();
      notifyListeners();
    } catch (e) {
      _setError('Google sign-in failed');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithApple() async {
    _setLoading(true);
    _clearError();

    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oAuthProvider = OAuthProvider('apple.com');
      final firebaseCredential = oAuthProvider.credential(
        idToken: credential.identityToken,
        accessToken: credential.authorizationCode,
      );

      await _firebaseAuth.signInWithCredential(firebaseCredential);

      // Login with backend
      final response = await _apiService.socialLogin(
        'apple',
        credential.identityToken!,
      );
      await _storage.saveAuthToken(response['token']);
      await _storage.saveUserId(response['user']['id']);

      _user = UserModel.fromJson(response['user']);

      await _updateFCMToken();
      notifyListeners();
    } catch (e) {
      _setError('Apple sign-in failed');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithTwitter() async {
    _setLoading(true);
    _clearError();

    try {
      // Note: Add your Twitter API keys in the TwitterLogin constructor
      final twitterLogin = TwitterLogin(
        apiKey: 'YOUR_TWITTER_API_KEY',
        apiSecretKey: 'YOUR_TWITTER_API_SECRET',
        redirectURI: 'reminder-app://',
      );

      final authResult = await twitterLogin.login();

      if (authResult.status == TwitterLoginStatus.loggedIn) {
        final credential = TwitterAuthProvider.credential(
          accessToken: authResult.authToken!,
          secret: authResult.authTokenSecret!,
        );

        await _firebaseAuth.signInWithCredential(credential);

        // Login with backend
        final response = await _apiService.socialLogin(
          'twitter',
          authResult.authToken!,
        );
        await _storage.saveAuthToken(response['token']);
        await _storage.saveUserId(response['user']['id']);

        _user = UserModel.fromJson(response['user']);

        await _updateFCMToken();
        notifyListeners();
      } else {
        _setError('Twitter sign-in cancelled');
      }
    } catch (e) {
      _setError('Twitter sign-in failed');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);

    try {
      await _firebaseAuth.signOut();
      await GoogleSignIn().signOut();
      await _storage.clearAll();

      _user = null;
      notifyListeners();
    } catch (e) {
      _setError('Logout failed');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      final response = await _apiService.getUserProfile();
      _user = UserModel.fromJson(response);
      notifyListeners();
    } catch (e) {
      await _storage.clearAuthToken();
      throw AuthException('Failed to load user profile');
    }
  }

  Future<void> _updateFCMToken() async {
    try {
      final fcmToken = await _notificationService.getFCMToken();
      if (fcmToken != null) {
        await _apiService.updateFCMToken(fcmToken);
      }
    } catch (e) {
      print('Failed to update FCM token: $e');
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  String _getFirebaseErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Incorrect password';
      case 'email-already-in-use':
        return 'Email is already registered';
      case 'invalid-email':
        return 'Invalid email address';
      case 'weak-password':
        return 'Password is too weak';
      case 'user-disabled':
        return 'This account has been disabled';
      default:
        return 'Authentication failed';
    }
  }
}
