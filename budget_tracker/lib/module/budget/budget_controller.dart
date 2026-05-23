import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';

class BudgetController extends GetxController {
  // Observable variables
  final isLoading = false.obs;
  final currentMonth = 'November 2025'.obs;
  final totalBudget = 16000.0.obs;
  final totalSpent = 9250.0.obs;

  // Category budgets list
  final categoryBudgets = <CategoryBudget>[].obs;

  // Budget alert
  final showAlert = true.obs;
  final alertMessage = "You've spent 57.8% of your monthly budget. Stay on track to meet your savings goals!".obs;

  @override
  void onInit() {
    super.onInit();
    _initializeCategoryBudgets();
  }

  // Initialize category budgets with sample data
  void _initializeCategoryBudgets() {
    categoryBudgets.value = [
      CategoryBudget(
        id: '1',
        category: 'Food',
        icon: AppAssets.foodIcon,
        spent: 2500,
        budget: 4000,
        color: AppColors.foodColor,
      ),
      CategoryBudget(
        id: '2',
        category: 'Transport',
        icon: AppAssets.transportIcon,
        spent: 1200,
        budget: 2000,
        color: AppColors.transportColor,
      ),
      CategoryBudget(
        id: '3',
        category: 'Shopping',
        icon: AppAssets.shoppingIcon,
        spent: 1800,
        budget: 3000,
        color: AppColors.shoppingColor,
      ),
      CategoryBudget(
        id: '4',
        category: 'Bills',
        icon: AppAssets.billsIcon,
        spent: 1500,
        budget: 2500,
        color: AppColors.billsColor,
      ),
      CategoryBudget(
        id: '5',
        category: 'Healthcare',
        icon: AppAssets.healthcareIcon,
        spent: 950,
        budget: 1500,
        color: AppColors.healthcareColor,
      ),
      CategoryBudget(
        id: '6',
        category: 'Education',
        icon: AppAssets.educationIcon,
        spent: 500,
        budget: 1000,
        color: AppColors.educationColor,
      ),
      CategoryBudget(
        id: '7',
        category: 'Others',
        icon: AppAssets.othersIcon,
        spent: 1300,
        budget: 2000,
        color: AppColors.othersColor,
      ),
    ];
    _updateTotalSpent();
  }

  // Calculate remaining budget
  double get remainingBudget => (totalBudget.value - totalSpent.value).clamp(0.0, double.infinity);

  // Calculate budget percentage
  double get budgetPercentage => totalBudget.value > 0 ? (totalSpent.value / totalBudget.value).clamp(0.0, 1.0) : 0.0;

  // Update total spent based on category budgets
  void _updateTotalSpent() {
    double total = 0;
    for (var budget in categoryBudgets) {
      total += budget.spent;
    }
    totalSpent.value = total;
  }

  // Edit budget
  void editBudget() {
    Get.snackbar(
      'Edit Budget',
      'Budget editing functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Add new category budget
  void addNewCategoryBudget() {
    Get.snackbar(
      'Add Category',
      'Add new category budget functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Edit category budget
  void editCategoryBudget(String categoryId) {
    Get.snackbar(
      'Edit Category',
      'Edit category budget functionality coming soon!',
      backgroundColor: AppColors.buttonPrimaryColor,
      colorText: AppColors.whiteTextColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  // Dismiss alert
  void dismissAlert() {
    showAlert.value = false;
  }

  // Update category budget
  void updateCategoryBudget(String categoryId, double newSpent) {
    final index = categoryBudgets.indexWhere((budget) => budget.id == categoryId);
    if (index != -1) {
      categoryBudgets[index] = categoryBudgets[index].copyWith(spent: newSpent);
      categoryBudgets.refresh();
      _updateTotalSpent();
    }
  }

  // Get category budget by id
  CategoryBudget? getCategoryBudget(String categoryId) {
    try {
      return categoryBudgets.firstWhere((budget) => budget.id == categoryId);
    } catch (e) {
      return null;
    }
  }
}

// Category Budget Model
class CategoryBudget {
  final String id;
  final String category;
  final IconData icon;
  final double spent;
  final double budget;
  final Color color;

  CategoryBudget({
    required this.id,
    required this.category,
    required this.icon,
    required this.spent,
    required this.budget,
    required this.color,
  });

  double get remaining => (budget - spent).clamp(0.0, double.infinity);
  double get percentage => budget > 0 ? (spent / budget).clamp(0.0, 1.0) : 0.0;
  bool get isOverBudget => spent > budget;

  CategoryBudget copyWith({
    String? id,
    String? category,
    IconData? icon,
    double? spent,
    double? budget,
    Color? color,
  }) {
    return CategoryBudget(
      id: id ?? this.id,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      spent: spent ?? this.spent,
      budget: budget ?? this.budget,
      color: color ?? this.color,
    );
  }
}