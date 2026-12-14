import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/expense.dart';
import '../models/expense_category.dart';
import '../providers/expense_provider.dart';
import 'add_expense_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        backgroundColor: Color.fromARGB(255, 58, 183, 79),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'By Date'),
            Tab(text: 'By Category'),
          ],
          unselectedLabelColor: Colors.black54,
          indicatorColor: Colors.grey[300],
          dividerColor: Colors.grey[300],
          labelColor: Colors.white,
        ),
      ),
      drawer: _buildDrawer(context),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildExpensesByDate(context),
          buildExpensesByCategory(context),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 58, 183, 79),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const AddExpenseScreen();
              },
            ),
          );
        },
        tooltip: 'Add Expense',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 58, 183, 79)),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(
              Icons.category,
              color: Color.fromARGB(255, 58, 183, 79),
            ),
            title: const Text('Category Management'),
            onTap: () {
              Navigator.pop(context);

              Navigator.pushNamed(context, '/manage_categories');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.tag,
              color: Color.fromARGB(255, 58, 183, 79),
            ),
            title: const Text('Tag Management'),
            onTap: () {
              Navigator.pop(context);

              Navigator.pushNamed(context, '/manage_tags');
            },
          ),
        ],
      ),
    );
  }

  Widget buildExpensesByDate(BuildContext context) {
    return Consumer<ExpenseProvider>(
      builder: (context, provider, child) {
        if (provider.expenses.isEmpty) {
          return Center(
            child: Text(
              'Press + to add expenses.',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          itemCount: provider.expenses.length,
          itemBuilder: (context, index) {
            final expense = provider.expenses[index];

            final formattedDate = DateFormat(
              'MMM dd, yyyy',
            ).format(expense.date);

            return Dismissible(
              key: Key(expense.id),
              direction: DismissDirection.endToStart,
              onDismissed: (direction) {
                provider.removeExpense(expense.id);
              },
              background: Container(
                color: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.centerRight,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                color: Colors.purple[50],
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  title: Text(
                    '${expense.payee} - \$${expense.amount.toStringAsFixed(2)}',
                  ),
                  subtitle: Text(
                    '$formattedDate - Category: '
                    '${getCategoryNameById(context, expense.categoryId)}',
                  ),
                  trailing: const Icon(
                    Icons.edit,
                    color: Color.fromARGB(255, 58, 183, 79),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return AddExpenseScreen(initialExpense: expense);
                        },
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget buildExpensesByCategory(BuildContext context) {
    return Consumer<ExpenseProvider>(
      builder: (context, provider, child) {
        if (provider.expenses.isEmpty) {
          return Center(
            child: Text(
              'Press + to add expenses.',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
          );
        }

        final grouped = groupBy(
          provider.expenses,
          (Expense expense) => expense.categoryId,
        );

        return ListView(
          children: grouped.entries.map((entry) {
            final categoryName = getCategoryNameById(context, entry.key);

            final total = entry.value.fold(0.0, (
              double previous,
              Expense expense,
            ) {
              return previous + expense.amount;
            });

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    '$categoryName - Total: '
                    '\$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: entry.value.length,
                  itemBuilder: (context, index) {
                    final expense = entry.value[index];

                    return ListTile(
                      leading: const Icon(
                        Icons.monetization_on,
                        color: Color.fromARGB(255, 58, 183, 79),
                      ),
                      title: Text(
                        '${expense.payee} - '
                        '\$${expense.amount.toStringAsFixed(2)}',
                      ),
                      subtitle: Text(
                        DateFormat('MMM dd, yyyy').format(expense.date),
                      ),
                    );
                  },
                ),
              ],
            );
          }).toList(),
        );
      },
    );
  }

  String getCategoryNameById(BuildContext context, String categoryId) {
    final provider = Provider.of<ExpenseProvider>(context, listen: false);

    final category = provider.categories.firstWhere(
      (category) => category.id == categoryId,
      orElse: () {
        return ExpenseCategory(id: '', name: 'Unknown');
      },
    );

    return category.name;
  }
}
