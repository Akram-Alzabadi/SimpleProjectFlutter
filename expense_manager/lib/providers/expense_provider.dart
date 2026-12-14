import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

import '../models/expense.dart';
import '../models/expense_category.dart';
import '../models/tag.dart';

class ExpenseProvider with ChangeNotifier {
  final LocalStorage storage;

  List<Expense> _expenses = [];

  final List<ExpenseCategory> _categories = [
    ExpenseCategory(
      id: '1',
      name: 'Food',
      isDefault: true,
    ),
    ExpenseCategory(
      id: '2',
      name: 'Transport',
      isDefault: true,
    ),
    ExpenseCategory(
      id: '3',
      name: 'Entertainment',
      isDefault: true,
    ),
    ExpenseCategory(
      id: '4',
      name: 'Office',
      isDefault: true,
    ),
    ExpenseCategory(
      id: '5',
      name: 'Gym',
      isDefault: true,
    ),
  ];

  final List<Tag> _tags = [
    Tag(id: '1', name: 'Breakfast'),
    Tag(id: '2', name: 'Lunch'),
    Tag(id: '3', name: 'Dinner'),
    Tag(id: '4', name: 'Treat'),
    Tag(id: '5', name: 'Cafe'),
    Tag(id: '6', name: 'Restaurant'),
    Tag(id: '7', name: 'Train'),
    Tag(id: '8', name: 'Vacation'),
    Tag(id: '9', name: 'Birthday'),
    Tag(id: '10', name: 'Diet'),
    Tag(id: '11', name: 'MovieNight'),
    Tag(id: '12', name: 'Tech'),
    Tag(id: '13', name: 'CarStuff'),
    Tag(id: '14', name: 'SelfCare'),
    Tag(id: '15', name: 'Streaming'),
  ];

  List<Expense> get expenses => _expenses;

  List<ExpenseCategory> get categories =>
      _categories;

  List<Tag> get tags => _tags;

  ExpenseProvider(this.storage) {
    _loadExpensesFromStorage();
  }

  void _loadExpensesFromStorage() {
    final storedExpenses =
    storage.getItem('expenses');

    if (storedExpenses != null) {
      final List<dynamic> decoded =
      jsonDecode(storedExpenses as String);

      _expenses = decoded
          .map(
            (item) => Expense.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList();

      notifyListeners();
    }
  }

  void _saveExpensesToStorage() {
    storage.setItem(
      'expenses',
      jsonEncode(
        _expenses
            .map((expense) => expense.toJson())
            .toList(),
      ),
    );
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpensesToStorage();
    notifyListeners();
  }

  void addOrUpdateExpense(Expense expense) {
    final index = _expenses.indexWhere(
          (item) => item.id == expense.id,
    );

    if (index != -1) {
      _expenses[index] = expense;
    } else {
      _expenses.add(expense);
    }

    _saveExpensesToStorage();
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere(
          (expense) => expense.id == id,
    );

    _saveExpensesToStorage();
    notifyListeners();
  }

  void addCategory(
      ExpenseCategory category,
      ) {
    final exists = _categories.any(
          (item) => item.name == category.name,
    );

    if (!exists) {
      _categories.add(category);
      notifyListeners();
    }
  }

  void deleteCategory(String id) {
    _categories.removeWhere(
          (category) => category.id == id,
    );

    notifyListeners();
  }

  void addTag(Tag tag) {
    final exists = _tags.any(
          (item) => item.name == tag.name,
    );

    if (!exists) {
      _tags.add(tag);
      notifyListeners();
    }
  }

  void deleteTag(String id) {
    _tags.removeWhere(
          (tag) => tag.id == id,
    );

    notifyListeners();
  }
}