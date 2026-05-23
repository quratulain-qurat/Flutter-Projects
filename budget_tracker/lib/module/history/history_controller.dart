import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryController extends GetxController {
  final searchText = ''.obs;
  final selectedTab = 0.obs; // 0: All, 1: Income, 2: Expense

  // sample transactions (could be replaced with service call)
  final transactions = <Map<String, dynamic>>[
    {
      'title': 'Grocery Shopping',
      'category': 'Food',
      'amount': 450,
      'date': 'Yesterday',
      'type': 'expense',
    },
    {
      'title': 'Salary',
      'category': 'Income',
      'amount': 25000,
      'date': 'Nov 23, 2025',
      'type': 'income',
    },
    {
      'title': 'Uber Ride',
      'category': 'Transport',
      'amount': 85,
      'date': 'Nov 22, 2025',
      'type': 'expense',
    },
    {
      'title': 'Electric Bill',
      'category': 'Bills',
      'amount': 320,
      'date': 'Nov 21, 2025',
      'type': 'expense',
    },
    {
      'title': 'Online Shopping',
      'category': 'Shopping',
      'amount': 1200,
      'date': 'Nov 20, 2025',
      'type': 'expense',
    },
    {
      'title': 'Freelance Project',
      'category': 'Income',
      'amount': 5000,
      'date': 'Nov 19, 2025',
      'type': 'income',
    },
    {
      'title': 'Restaurant',
      'category': 'Food',
      'amount': 850,
      'date': 'Nov 18, 2025',
      'type': 'expense',
    },
    {
      'title': 'Netflix Subscription',
      'category': 'Bills',
      'amount': 199,
      'date': 'Nov 17, 2025',
      'type': 'expense',
    },
    {
      'title': 'Pharmacy',
      'category': 'Healthcare',
      'amount': 450,
      'date': 'Nov 16, 2025',
      'type': 'expense',
    },
    {
      'title': 'Book Purchase',
      'category': 'Education',
      'amount': 500,
      'date': 'Nov 15, 2025',
      'type': 'expense',
    },
  ].obs;

  // filtered/visible transactions
  RxList<Map<String, dynamic>> visibleTransactions = <Map<String, dynamic>>[].obs;

  final searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    visibleTransactions.assignAll(transactions);
    debounce(searchText, (_) => _applyFilters(), time: const Duration(milliseconds: 300));
    ever(selectedTab, (_) => _applyFilters());
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void setSearch(String q) => searchText.value = q;
  void setTab(int idx) => selectedTab.value = idx;

  void _applyFilters() {
    final q = searchText.value.trim().toLowerCase();
    final tab = selectedTab.value;

    final filtered = transactions.where((t) {
      final title = (t['title'] ?? '').toString().toLowerCase();
      final category = (t['category'] ?? '').toString().toLowerCase();
      final type = (t['type'] ?? '').toString().toLowerCase();

      if (tab == 1 && type != 'income') return false;
      if (tab == 2 && type != 'expense') return false;

      if (q.isEmpty) return true;
      return title.contains(q) || category.contains(q);
    }).toList();

    visibleTransactions.assignAll(filtered);
  }

  // group transactions by date string order preserved
  Map<String, List<Map<String, dynamic>>> groupedByDate() {
    final Map<String, List<Map<String, dynamic>>> map = {};
    for (var t in visibleTransactions) {
      final d = t['date']?.toString() ?? 'Unknown';
      map.putIfAbsent(d, () => []).add(t);
    }
    return map;
  }
}
