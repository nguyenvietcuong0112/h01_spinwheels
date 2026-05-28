import 'package:get/get.dart';
import 'package:injectable/injectable.dart';
import '../../domain/models/google_user_model.dart';
import '../../domain/repositories/auth_repository.dart';

@injectable
class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  final Rx<GoogleUserModel?> currentUser = Rx<GoogleUserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    signInSilently();
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final GoogleUserModel? user = await _authRepository.signInWithGoogle();
      if (user != null) {
        currentUser.value = user;
      }
    } catch (e) {
      errorMessage.value = _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInSilently() async {
    try {
      isLoading.value = true;
      final GoogleUserModel? user = await _authRepository.signInSilently();
      if (user != null) {
        currentUser.value = user;
      }
    } catch (e) {
      // Silent sign in failure is usually ignored
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _authRepository.signOut();
      currentUser.value = null;
    } catch (e) {
      errorMessage.value = _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  String _handleError(dynamic e) {
    // Basic error mapping
    final String error = e.toString();
    if (error.contains('sign_in_failed')) return 'Sign in failed. Please try again.';
    if (error.contains('network_error')) return 'Network error. Check your connection.';
    if (error.contains('user_cancelled_sign_in')) return 'Sign in cancelled.';
    return 'An unexpected error occurred: $error';
  }
}
