import '../models/google_user_model.dart';

abstract class AuthRepository {
  Future<GoogleUserModel?> signInWithGoogle();
  Future<void> signOut();
  Future<GoogleUserModel?> signInSilently();
  Future<bool> isSignedIn();
  Future<GoogleUserModel?> getCurrentUser();
}
