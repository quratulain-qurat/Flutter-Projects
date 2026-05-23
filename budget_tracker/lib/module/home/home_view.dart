import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../widget/balance_card.dart';
import '../../widget/transaction_list_item.dart';
import '../../constants/app_assets.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Obx(() {
          // build category data map for SpendingOverviewCard
          final catData = Map<String, double>.from(controller.categories);

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top spacing to mimic rounded gradient card area
                    const SizedBox(height: 8),

                    // Balance Card
                    BalanceCard(
                      totalBalance: controller.totalBalance.value.toStringAsFixed(0),
                      income: controller.income.value.toStringAsFixed(0),
                      expense: controller.expense.value.toStringAsFixed(0),
                    ),

                    // Spending Overview (uses pie chart placeholder)
                    SpendingOverviewCard(categoryData: catData),

                    // Recent Transactions header and list
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recent Transactions',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryTextColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('See All', style: TextStyle(color: AppColors.activeTabColor)),
                          ),
                        ],
                      ),
                    ),

                    Obx(() {
                      return Column(
                        children: controller.recentTransactions.map((txn) {
                          return TransactionListItem(
                            title: txn['title'] ?? '',
                            category: txn['category'] ?? '',
                            amount: txn['amount'].toString(),
                            date: txn['date'] ?? '',
                            type: txn['type'] ?? 'expense',
                          );
                        }).toList(),
                      );
                    }),

                    const SizedBox(height: 120),
                  ],
                ),
              ),

              // Floating Add Button (bottom-right)
              Positioned(
                right: 20,
                bottom: 90,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(28),
                      onTap: () {
                        // navigate to add transaction (not yet implemented)
                        Get.toNamed('/add-transaction');
                      },
                      child: const Icon(AppAssets.addIcon, color: AppColors.whiteTextColor),
                    ),
                  ),
                ),
              ),

              // Bottom navigation placeholder - user already has bottom nav widget
            ],
          );
        }),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(AppAssets.homeIcon), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(AppAssets.historyIcon), label: 'History'),
          BottomNavigationBarItem(icon: Icon(AppAssets.budgetIcon), label: 'Budget'),
          BottomNavigationBarItem(icon: Icon(AppAssets.profileIcon), label: 'Profile'),
        ],
      ),
    );
  }
}
