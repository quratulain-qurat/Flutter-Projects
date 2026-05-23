import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/category_budget_item.dart';
import '../../widget/custom_button.dart';
import '../../constants/app_colors.dart';
import 'budget_controller.dart';

class BudgetView extends GetView<BudgetController> {
  const BudgetView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with title
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Monthly Budget',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryTextColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.editBudget,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit,
                            color: AppColors.buttonPrimaryColor,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'Edit',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.buttonPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Monthly Budget Card
              Obx(() => MonthlyBudgetCard(
                month: controller.currentMonth.value,
                totalBudget: controller.totalBudget.value,
                totalSpent: controller.totalSpent.value,
                onEdit: controller.editBudget,
              )),

              // Budget Alert
              Obx(() => controller.showAlert.value
                  ? BudgetAlert(
                      message: controller.alertMessage.value,
                      onDismiss: controller.dismissAlert,
                    )
                  : const SizedBox.shrink()),

              // Category Budgets Section
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  'Category Budgets',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryTextColor,
                  ),
                ),
              ),

              // Category Budget List
              Obx(() => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // Category budget items
                    ...controller.categoryBudgets.map((budget) =>
                      GestureDetector(
                        onTap: () => controller.editCategoryBudget(budget.id),
                        child: CategoryBudgetItem(
                          category: budget.category,
                          icon: budget.icon,
                          spent: budget.spent,
                          budget: budget.budget,
                          categoryColor: budget.color,
                        ),
                      ),
                    ).toList(),

                    // Add New Category Budget Button
                    const SizedBox(height: 8),
                    CustomButton(
                      text: '+ Add New Category Budget',
                      onPressed: controller.addNewCategoryBudget,
                      backgroundColor: AppColors.buttonPrimaryColor,
                      textColor: AppColors.buttonPrimaryColor,
                      isOutlined: true,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}