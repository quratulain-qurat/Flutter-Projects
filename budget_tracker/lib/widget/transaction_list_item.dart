import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class TransactionListItem extends StatelessWidget {
  final String title;
  final String category;
  final String amount;
  final String date;
  final String type; // 'income' or 'expense'
  final String currency;
  final VoidCallback? onTap;

  const TransactionListItem({
    Key? key,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    this.currency = '₹',
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isIncome = type.toLowerCase() == 'income';
    final categoryIcon = AppAssets.getCategoryIcon(category);
    final categoryColor = _getCategoryColor(category);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Material(
        color: AppColors.cardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.borderColor,
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                // Category Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    categoryIcon,
                    size: 24,
                    color: categoryColor,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Transaction Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.lightTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Amount
                Text(
                  '${isIncome ? '+' : '-'}$currency$amount',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isIncome ? AppColors.incomeColor : AppColors.expenseColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return AppColors.foodColor;
      case 'transport':
        return AppColors.transportColor;
      case 'shopping':
        return AppColors.shoppingColor;
      case 'bills':
        return AppColors.billsColor;
      case 'healthcare':
        return AppColors.healthcareColor;
      case 'education':
        return AppColors.educationColor;
      case 'income':
      case 'salary':
        return AppColors.incomeColor;
      default:
        return AppColors.othersColor;
    }
  }
}

// Transaction Section Header for grouping by date
class TransactionSectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const TransactionSectionHeader({
    Key? key,
    required this.title,
    this.trailing,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryTextColor,
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

// Recent Transactions Widget with "See All" button
class RecentTransactionsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;
  final VoidCallback? onSeeAll;
  final String currency;

  const RecentTransactionsWidget({
    Key? key,
    required this.transactions,
    this.onSeeAll,
    this.currency = '₹',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadowColor,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Row(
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
              if (onSeeAll != null)
                GestureDetector(
                  onTap: onSeeAll,
                  child: const Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.activeTabColor,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Transaction List
          if (transactions.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No transactions yet',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ),
            )
          else
            Column(
              children: transactions.take(5).map((transaction) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TransactionListItem(
                    title: transaction['title'] ?? '',
                    category: transaction['category'] ?? '',
                    amount: transaction['amount']?.toString() ?? '0',
                    date: transaction['date'] ?? '',
                    type: transaction['type'] ?? 'expense',
                    currency: currency,
                    onTap: () {
                      // Handle transaction tap
                    },
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}