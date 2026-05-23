import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class BalanceCard extends StatelessWidget {
  final String totalBalance;
  final String income;
  final String expense;
  final String currency;
  final VoidCallback? onIncomePressed;
  final VoidCallback? onExpensePressed;

  const BalanceCard({
    Key? key,
    required this.totalBalance,
    required this.income,
    required this.expense,
    this.currency = '₹',
    this.onIncomePressed,
    this.onExpensePressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Balance',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.whiteTextColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$currency$totalBalance',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteTextColor,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: IncomeExpenseCard(
                  type: 'Income',
                  amount: '$currency$income',
                  icon: Icons.arrow_downward,
                  onPressed: onIncomePressed,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: IncomeExpenseCard(
                  type: 'Expense',
                  amount: '$currency$expense',
                  icon: Icons.arrow_upward,
                  onPressed: onExpensePressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class IncomeExpenseCard extends StatelessWidget {
  final String type;
  final String amount;
  final IconData icon;
  final VoidCallback? onPressed;

  const IncomeExpenseCard({
    Key? key,
    required this.type,
    required this.amount,
    required this.icon,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: AppColors.whiteTextColor,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  type,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.whiteTextColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              amount,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.whiteTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Spending Overview Card with Pie Chart placeholder
class SpendingOverviewCard extends StatelessWidget {
  final Map<String, double> categoryData;
  final String currency;

  const SpendingOverviewCard({
    Key? key,
    required this.categoryData,
    this.currency = '₹',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Spending Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryTextColor,
            ),
          ),
          const SizedBox(height: 20),
          // Pie Chart Placeholder
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.surfaceColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'Pie Chart\n(Chart Package Required)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Category Legend
          _buildCategoryLegend(),
        ],
      ),
    );
  }

  Widget _buildCategoryLegend() {
    final colors = [
      AppColors.foodColor,
      AppColors.transportColor,
      AppColors.shoppingColor,
      AppColors.billsColor,
      AppColors.healthcareColor,
      AppColors.othersColor,
    ];

    return Column(
      children: categoryData.entries.map((entry) {
        final index = categoryData.keys.toList().indexOf(entry.key);
        final color = colors[index % colors.length];
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  entry.key,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryTextColor,
                  ),
                ),
              ),
              Text(
                '${((entry.value / categoryData.values.reduce((a, b) => a + b)) * 100).toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondaryTextColor,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}