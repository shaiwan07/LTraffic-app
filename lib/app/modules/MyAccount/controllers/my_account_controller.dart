import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class MyAccountController extends GetxController {
  // Cached user info (loaded from SharedPreferences — no extra network call)
  final userName = ''.obs;
  final userEmail = ''.obs;
  final userTeam = ''.obs;
  final userLevel = 0.obs;
  final isLoggingOut = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCachedUser();
  }

  Future<void> _loadCachedUser() async {
    userName.value  = await ApiMethods.getCachedUserName();
    userEmail.value = await ApiMethods.getCachedEmail();
    userTeam.value  = await ApiMethods.getCachedTeam();
    userLevel.value = await ApiMethods.getCachedLevel();
  }

  // ── Logout ─────────────────────────────────────────────────────────────────

  Future<void> signOut() async {
    // Show confirmation dialog before logging out
    final confirmed = await Get.dialog<bool>(
      _LogoutConfirmDialog(),
      barrierDismissible: false,
    );
    if (confirmed != true) return;

    isLoggingOut.value = true;
    await ApiMethods.logout(); // calls API + clears SharedPreferences
    isLoggingOut.value = false;

    // Navigate to welcome / login and remove all previous routes
    Get.offAllNamed(Routes.WELCOME_SCREEN);
  }
}

// ─── Confirmation dialog ────────────────────────────────────────────────────

class _LogoutConfirmDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      contentPadding: const EdgeInsets.fromLTRB(24, 28, 24, 8),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFFFEE2E2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.logout_rounded,
              color: Color(0xFFEF4444),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Sign Out',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1D23),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Are you sure you want to sign out of your account?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF5A6175),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(result: false),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF5A6175),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Get.back(result: true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEF4444),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Sign Out',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}