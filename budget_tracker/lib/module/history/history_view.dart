import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/custom_text_field.dart';
import '../../widget/transaction_list_item.dart';
import '../../widget/bottom_navigation.dart';
import '../../constants/app_colors.dart';
import 'history_controller.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header card with search and tabs
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.cardShadowColor,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Transaction History',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryTextColor,
                        ),
                      ),
                      // placeholder for trailing
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Search field
                  CustomTextField(
                    hint: 'Search transactions...',
                    controller: controller.searchController,
                    onChanged: controller.setSearch,
                    prefixIcon: const Icon(Icons.search, color: AppColors.hintTextColor),
                  ),
                  const SizedBox(height: 12),

                  // Tabs + filter button
                  Row(
                    children: [
                      Expanded(
                        child: TransactionTabFilter(
                          tabs: const ['All', 'Income', 'Expense'],
                          selectedIndex: controller.selectedTab.value,
                          onTabChanged: (i) => controller.setTab(i),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilterButton(
                        onPressed: () {
                          // TODO: open filter modal
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Transactions list (grouped by date)
            Expanded(
              child: Obx(() {
                final groups = controller.groupedByDate();
                if (controller.visibleTransactions.isEmpty) {
                  return const Center(
                    child: Text('No transactions found', style: TextStyle(color: AppColors.secondaryTextColor)),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: groups.entries.map((entry) {
                    final date = entry.key;
                    final items = entry.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text(
                            date,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondaryTextColor,
                            ),
                          ),
                        ),
                        Column(
                          children: items.map((txn) {
                            return TransactionListItem(
                              title: txn['title'] ?? '',
                              category: txn['category'] ?? '',
                              amount: txn['amount'].toString(),
                              date: txn['date'] ?? '',
                              type: txn['type'] ?? 'expense',
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }).toList(),
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: 1,
        onTap: (i) {
          // handle tab change if needed
        },
      ),
    );
  }
}
