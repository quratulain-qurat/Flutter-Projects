import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../module/auth/auth_view.dart';
import '../module/auth/auth_binding.dart';
import '../module/home/home_view.dart';
import '../module/home/home_binding.dart';
import '../module/history/history_view.dart';
import '../module/history/history_binding.dart';
import '../module/budget/budget_view.dart';
import '../module/budget/budget_binding.dart';
import '../module/profile/profile_view.dart';
import '../module/profile/profile_binding.dart';

class AppRoutes {
  static const String auth = '/auth';
  static const String login = '/login';
  static const String home = '/home';
  static const String history = '/history';
  static const String budget = '/budget';
  static const String profile = '/profile';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';

  static List<GetPage> get routes => [
    GetPage(
      name: auth,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: login,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: history,
      page: () => const HistoryView(),
      binding: HistoryBinding(),
    ),
    GetPage(
      name: budget,
      page: () => const BudgetView(),
      binding: BudgetBinding(),
    ),
    GetPage(
      name: profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    // Add more routes as needed
  ];

  // Legacy routes for compatibility
  static Map<String, WidgetBuilder> get legacyRoutes => {
    auth: (context) => const AuthView(),
    // Add more named routes here
  };
}
