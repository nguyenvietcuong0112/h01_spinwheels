import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../manager/auth_controller.dart';
import '../../domain/models/google_user_model.dart';
import '../../../../di/dependency_injection.dart';
import '../../../home/presentation/pages/home_page.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the controller from GetIt or GetX
    final AuthController controller = Get.put(getIt<AuthController>());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Sign-In'),
      ),
      body: Center(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const CircularProgressIndicator();
          }

            final GoogleUserModel? user = controller.currentUser.value;
          if (user != null) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (user.photoUrl != null)
                  CircleAvatar(
                    backgroundImage: NetworkImage(user.photoUrl!),
                    radius: 40,
                  ),
                const SizedBox(height: 16),
                Text('Welcome, ${user.displayName ?? 'User'}!',
                    style: Theme.of(context).textTheme.headlineSmall),
                Text(user.email, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: controller.signOut,
                  child: const Text('Logout'),
                ),
              ],
            );
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (controller.errorMessage.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const Text('Please sign in to continue'),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: const Text('Sign in with Google'),
                onPressed: () async {
                  await controller.signInWithGoogle();
                  if (controller.currentUser.value != null) {
                    Get.offAll(() => const HomePage());
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
