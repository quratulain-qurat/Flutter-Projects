import 'package:flutter/material.dart';

class AppAssets {
  // App Logo and Branding
  static const String appLogo = 'assets/images/app_logo.png';
  static const String appIcon = 'assets/images/app_icon.png';

  // Navigation Icons
  static const IconData homeIcon = Icons.home;
  static const IconData historyIcon = Icons.history;
  static const IconData budgetIcon = Icons.pie_chart;
  static const IconData profileIcon = Icons.person;

  // Category Icons
  static const IconData foodIcon = Icons.restaurant;
  static const IconData transportIcon = Icons.directions_car;
  static const IconData shoppingIcon = Icons.shopping_bag;
  static const IconData billsIcon = Icons.receipt_long;
  static const IconData healthcareIcon = Icons.local_hospital;
  static const IconData educationIcon = Icons.school;
  static const IconData othersIcon = Icons.more_horiz;
  static const IconData salaryIcon = Icons.work;

  // Action Icons
  static const IconData addIcon = Icons.add;
  static const IconData editIcon = Icons.edit;
  static const IconData deleteIcon = Icons.delete;
  static const IconData searchIcon = Icons.search;
  static const IconData filterIcon = Icons.filter_list;
  static const IconData settingsIcon = Icons.settings;
  static const IconData notificationIcon = Icons.notifications;

  // Transaction Icons
  static const IconData incomeIcon = Icons.arrow_downward;
  static const IconData expenseIcon = Icons.arrow_upward;
  static const IconData transferIcon = Icons.swap_horiz;

  // Authentication Icons
  static const IconData emailIcon = Icons.email;
  static const IconData passwordIcon = Icons.lock;
  static const IconData visibilityIcon = Icons.visibility;
  static const IconData visibilityOffIcon = Icons.visibility_off;
  static const IconData googleIcon = Icons.g_mobiledata;

  // Form Icons
  static const IconData calendarIcon = Icons.calendar_today;
  static const IconData amountIcon = Icons.attach_money;
  static const IconData categoryIcon = Icons.category;
  static const IconData descriptionIcon = Icons.description;

  // Navigation Icons
  static const IconData backIcon = Icons.arrow_back;
  static const IconData forwardIcon = Icons.arrow_forward;
  static const IconData closeIcon = Icons.close;
  static const IconData menuIcon = Icons.menu;

  // Status Icons
  static const IconData successIcon = Icons.check_circle;
  static const IconData errorIcon = Icons.error;
  static const IconData warningIcon = Icons.warning;
  static const IconData infoIcon = Icons.info;

  // Chart and Analytics Icons
  static const IconData pieChartIcon = Icons.pie_chart;
  static const IconData barChartIcon = Icons.bar_chart;
  static const IconData lineChartIcon = Icons.show_chart;
  static const IconData trendingUpIcon = Icons.trending_up;
  static const IconData trendingDownIcon = Icons.trending_down;

  // Utility Icons
  static const IconData helpIcon = Icons.help;
  static const IconData supportIcon = Icons.support;
  static const IconData logoutIcon = Icons.logout;
  static const IconData darkModeIcon = Icons.dark_mode;
  static const IconData lightModeIcon = Icons.light_mode;
  static const IconData currencyIcon = Icons.currency_rupee;

  // Images (Add these to pubspec.yaml assets when available)
  static const String placeholderImage = 'assets/images/placeholder.png';
  static const String emptyStateImage = 'assets/images/empty_state.png';
  static const String onboardingImage1 = 'assets/images/onboarding_1.png';
  static const String onboardingImage2 = 'assets/images/onboarding_2.png';
  static const String onboardingImage3 = 'assets/images/onboarding_3.png';

  // Lottie Animations (if using Lottie)
  static const String loadingAnimation = 'assets/animations/loading.json';
  static const String successAnimation = 'assets/animations/success.json';
  static const String emptyAnimation = 'assets/animations/empty.json';

  // Helper method to get category icon by name
  static IconData getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'food':
        return foodIcon;
      case 'transport':
        return transportIcon;
      case 'shopping':
        return shoppingIcon;
      case 'bills':
        return billsIcon;
      case 'healthcare':
        return healthcareIcon;
      case 'education':
        return educationIcon;
      case 'salary':
      case 'income':
        return salaryIcon;
      default:
        return othersIcon;
    }
  }

  // Helper method to get transaction type icon
  static IconData getTransactionIcon(String type) {
    switch (type.toLowerCase()) {
      case 'income':
        return incomeIcon;
      case 'expense':
        return expenseIcon;
      case 'transfer':
        return transferIcon;
      default:
        return othersIcon;
    }
  }
}