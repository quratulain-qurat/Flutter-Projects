import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Blue Gradient
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color primaryLightBlue = Color(0xFF7BB3F0);
  static const Color primaryDarkBlue = Color(0xFF2E5BBA);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4ECDC4),
      Color(0xFF44A08D),
      Color(0xFF4A90E2),
    ],
  );

  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF6BB6FF),
      Color(0xFF4A90E2),
    ],
  );

  // Background Colors
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color cardBackgroundColor = Color(0xFFFFFFFF);
  static const Color surfaceColor = Color(0xFFF5F6FA);

  // Text Colors
  static const Color primaryTextColor = Color(0xFF2C3E50);
  static const Color secondaryTextColor = Color(0xFF7F8C8D);
  static const Color lightTextColor = Color(0xFFBDC3C7);
  static const Color whiteTextColor = Color(0xFFFFFFFF);

  // Status Colors
  static const Color successColor = Color(0xFF27AE60);
  static const Color errorColor = Color(0xFFE74C3C);
  static const Color warningColor = Color(0xFFF39C12);
  static const Color infoColor = Color(0xFF3498DB);

  // Income/Expense Colors
  static const Color incomeColor = Color(0xFF27AE60);
  static const Color expenseColor = Color(0xFFE74C3C);

  // Category Colors
  static const Color foodColor = Color(0xFFE74C3C);
  static const Color transportColor = Color(0xFFF39C12);
  static const Color shoppingColor = Color(0xFF9B59B6);
  static const Color billsColor = Color(0xFF3498DB);
  static const Color healthcareColor = Color(0xFF1ABC9C);
  static const Color educationColor = Color(0xFFE91E63);
  static const Color othersColor = Color(0xFF95A5A6);

  // Border Colors
  static const Color borderColor = Color(0xFFE5E5E5);
  static const Color focusedBorderColor = Color(0xFF4A90E2);

  // Button Colors
  static const Color buttonPrimaryColor = Color(0xFF4A90E2);
  static const Color buttonSecondaryColor = Color(0xFFECF0F1);
  static const Color buttonDisabledColor = Color(0xFFBDC3C7);

  // Navigation Colors
  static const Color activeTabColor = Color(0xFF4A90E2);
  static const Color inactiveTabColor = Color(0xFF95A5A6);

  // Input Field Colors
  static const Color inputFillColor = Color(0xFFF8F9FA);
  static const Color inputBorderColor = Color(0xFFE5E8EB);
  static const Color hintTextColor = Color(0xFFADB5BD);

  // Shadow Colors
  static const Color shadowColor = Color(0x1A000000);
  static const Color cardShadowColor = Color(0x0D000000);

  // Progress Bar Colors
  static const Color progressBackgroundColor = Color(0xFFE9ECEF);
  
  // Alert Colors
  static const Color alertBackgroundColor = Color(0xFFFFF3CD);
  static const Color alertBorderColor = Color(0xFFFFE69C);
  static const Color alertTextColor = Color(0xFF856404);
}