import 'dart:async';
import 'package:google_sign_in/google_sign_in.dart';
import '../../domain/models/google_user_model.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;
  GoogleSignInAccount? _currentUser;
  StreamSubscription<GoogleSignInAuthenticationEvent>? _subscription;

  final List<String> _scopes = [
    'email',
    'https://www.googleapis.com/auth/userinfo.profile',
    'openid',
  ];

  Future<void> _ensureInitialized() async {
    if (_isInitialized) return;
    
    // Listen to authentication events to track current user
    _subscription = _googleSignIn.authenticationEvents.listen((event) {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        _currentUser = event.user;
      } else if (event is GoogleSignInAuthenticationEventSignOut) {
        _currentUser = null;
      }
    });

    await _googleSignIn.initialize();
    _isInitialized = true;
  }

  @override
  Future<GoogleUserModel?> signInWithGoogle() async {
    try {
      await _ensureInitialized();
      
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final GoogleSignInClientAuthorization authz = await googleUser.authorizationClient.authorizeScopes(_scopes);
      
      _currentUser = googleUser;
      
      return GoogleUserModel.fromGoogleSignInAccount(
        googleUser,
        idToken: googleAuth.idToken,
        accessToken: authz.accessToken,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<GoogleUserModel?> signInSilently() async {
    try {
      await _ensureInitialized();
      final Future<GoogleSignInAccount?>? future = _googleSignIn.attemptLightweightAuthentication();
      if (future == null) return null;
      
      final GoogleSignInAccount? googleUser = await future;
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final GoogleSignInClientAuthorization authz = await googleUser.authorizationClient.authorizeScopes(_scopes);
      
      _currentUser = googleUser;

      return GoogleUserModel.fromGoogleSignInAccount(
        googleUser,
        idToken: googleAuth.idToken,
        accessToken: authz.accessToken,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isSignedIn() async {
    await _ensureInitialized();
    return _currentUser != null;
  }

  @override
  Future<GoogleUserModel?> getCurrentUser() async {
    await _ensureInitialized();
    if (_currentUser == null) return null;
    
    final GoogleSignInAuthentication googleAuth = _currentUser!.authentication;
    return GoogleUserModel.fromGoogleSignInAccount(
      _currentUser!,
      idToken: googleAuth.idToken,
    );
  }

  @override
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _googleSignIn.disconnect();
      _currentUser = null;
    } catch (e) {
      rethrow;
    }
  }
  
  @disposeMethod
  void dispose() {
    _subscription?.cancel();
  }
}
