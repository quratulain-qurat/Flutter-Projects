import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavigation({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.cardBackgroundColor,
      selectedItemColor: AppColors.activeTabColor,
      unselectedItemColor: AppColors.inactiveTabColor,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(AppAssets.homeIcon),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(AppAssets.historyIcon),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(AppAssets.budgetIcon),
          label: 'Budget',
        ),
        BottomNavigationBarItem(
          icon: Icon(AppAssets.profileIcon),
          label: 'Profile',
        ),
      ],
    );
  }
}

// Tab Filter Widget for Transaction History
class TransactionTabFilter extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final Function(int) onTabChanged;

  const TransactionTabFilter({
    Key? key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = index == selectedIndex;

          return Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.activeTabColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tab,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppColors.whiteTextColor : AppColors.secondaryTextColor,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// Filter Button Widget
class FilterButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool hasActiveFilter;

  const FilterButton({
    Key? key,
    required this.onPressed,
    this.hasActiveFilter = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: hasActiveFilter ? AppColors.activeTabColor : AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.borderColor,
          width: 0.5,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Icon(
              AppAssets.filterIcon,
              size: 20,
              color: hasActiveFilter ? AppColors.whiteTextColor : AppColors.secondaryTextColor,
            ),
          ),
        ),
      ),
    );
  }
}