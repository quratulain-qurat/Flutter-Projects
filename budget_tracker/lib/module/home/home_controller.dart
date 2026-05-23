import 'package:get/get.dart';

class HomeController extends GetxController {
  // Sample data for home screen
  final totalBalance = 15750.0.obs;
  final income = 25000.0.obs;
  final expense = 9250.0.obs;

  // Category spending data (label -> amount)
  final categories = <String, double>{
    'Food': 450.0,
    'Transport': 85.0,
    'Shopping': 1200.0,
    'Bills': 320.0,
    'Healthcare': 950.0,
    'Others': 1300.0,
  }.obs;

  // Recent transactions list
  final recentTransactions = <Map<String, dynamic>>[
    {
      'title': 'Grocery Shopping',
      'category': 'Food',
      'amount': 450,
      'date': 'Today',
      'type': 'expense',
    },
    {
      'title': 'Salary',
      'category': 'Income',
      'amount': 25000,
      'date': 'Yesterday',
      'type': 'income',
    },
    {
      'title': 'Uber Ride',
      'category': 'Transport',
      'amount': 85,
      'date': '2 days ago',
      'type': 'expense',
    },
    {
      'title': 'Electric Bill',
      'category': 'Bills',
      'amount': 320,
      'date': '3 days ago',
      'type': 'expense',
    },
    {
      'title': 'Online Shopping',
      'category': 'Shopping',
      'amount': 1200,
      'date': '4 days ago',
      'type': 'expense',
    },
  ].obs;

  void addTransaction(Map<String, dynamic> txn) {
    recentTransactions.insert(0, txn);
    // update totals
    if ((txn['type'] as String).toLowerCase() == 'income') {
      income.value += (txn['amount'] as num).toDouble();
      totalBalance.value += (txn['amount'] as num).toDouble();
    } else {
      expense.value += (txn['amount'] as num).toDouble();
      totalBalance.value -= (txn['amount'] as num).toDouble();
    }

    // update categories
    final cat = txn['category'] as String;
    categories[cat] = (categories[cat] ?? 0) + (txn['amount'] as num).toDouble();
  }
}
