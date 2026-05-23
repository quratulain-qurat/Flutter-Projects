import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class ProfileController extends GetxController {
  // Observable variables
  final isLoading = false.obs;
  final userName = 'John Doe'.obs;
  final userEmail = 'john.doe@example.com'.obs;
  final userAvatar = 'JD'.obs;
  
  // Settings
  final isDarkMode = false.obs;
  final notificationsEnabled = true.obs;
  final selectedCurrency = 'INR - Indian Rupee'.obs;
  
  // Available currencies
  final currencies = [
    'INR - Indian Rupee',
    'USD - US Dollar',
    'EUR - Euro',
    'GBP - British Pound',
    'JPY - Japanese Yen',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  // Load user data (normally from API/local storage)
  void _loadUserData() {
    // Simulate loading user data
    // In real app, this would fetch from API or local storage
  }

  // Edit Profile
  void editProfile() {
    Get.snackbar(
      'Edit Profile',
      'Edit profile functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Change Password
  void changePassword() {
    Get.snackbar(
      'Change Password',
      'Change password functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Manage Notifications
  void manageNotifications() {
    Get.snackbar(
      'Notifications',
      'Notification settings functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Toggle Dark Mode
  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    // In real app, this would update theme and save preference
    Get.snackbar(
      'Theme',
      value ? 'Dark mode enabled' : 'Light mode enabled',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Change Currency
  void changeCurrency() {
    Get.snackbar(
      'Currency',
      'Currency selection functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Help & Support
  void helpAndSupport() {
    Get.snackbar(
      'Help & Support',
      'Help & support functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Logout
  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        backgroundColor: AppColors.cardBackgroundColor,
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.secondaryTextColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              _performLogout();
            },
            child: Text(
              'Logout',
              style: TextStyle(color: AppColors.errorColor),
            ),
          ),
        ],
      ),
    );
  }

  // Perform logout action
  void _performLogout() {
    isLoading.value = true;
    
    // Simulate logout process
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      
      // Clear user data and navigate to login
      // In real app: clear local storage, tokens, etc.
      
      Get.snackbar(
        'Logged Out',
        'You have been successfully logged out',
        backgroundColor: AppColors.buttonPrimaryColor,
        colorText: AppColors.whiteTextColor,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
      );
      
      // Navigate to auth screen
      // Get.offAllNamed(AppRoutes.auth);
    });
  }

  // Update user info
  void updateUserInfo(String name, String email) {
    userName.value = name;
    userEmail.value = email;
    // Generate avatar initials
    userAvatar.value = _generateAvatarInitials(name);
  }

  // Generate avatar initials from name
  String _generateAvatarInitials(String name) {
    List<String> nameParts = name.split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty) {
      return nameParts[0][0].toUpperCase();
    }
    return 'U';
  }
}