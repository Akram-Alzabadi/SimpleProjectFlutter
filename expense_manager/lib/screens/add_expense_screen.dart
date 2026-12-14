import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/expense.dart';
import '../providers/expense_provider.dart';
import '../widgets/add_category_dialog.dart';
import '../widgets/add_tag_dialog.dart';

class AddExpenseScreen extends StatefulWidget {
  final Expense? initialExpense;

  const AddExpenseScreen({
    super.key,
    this.initialExpense,
  });

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {
  late TextEditingController _amountController;
  late TextEditingController _payeeController;
  late TextEditingController _noteController;

  String? _selectedCategoryId;
  String? _selectedTagId;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _amountController = TextEditingController(
      text: widget.initialExpense?.amount.toString() ?? '',
    );

    _payeeController = TextEditingController(
      text: widget.initialExpense?.payee ?? '',
    );

    _noteController = TextEditingController(
      text: widget.initialExpense?.note ?? '',
    );

    _selectedCategoryId =
        widget.initialExpense?.categoryId;

    _selectedTagId =
        widget.initialExpense?.tag;

    _selectedDate =
        widget.initialExpense?.date ?? DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<ExpenseProvider>(context);

    final isEditing =
        widget.initialExpense != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? 'Edit Expense'
              : 'Add Expense',
        ),
        backgroundColor:  Color.fromARGB(255, 58, 183, 79),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildTextField(
              controller: _amountController,
              label: 'Amount',
              type: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            buildTextField(
              controller: _payeeController,
              label: 'Payee',
              type: TextInputType.text,
            ),
            buildTextField(
              controller: _noteController,
              label: 'Note',
              type: TextInputType.text,
            ),
            buildDateField(_selectedDate),
            const SizedBox(height: 8),
            buildCategoryDropdown(provider),
            const SizedBox(height: 8),
            buildTagDropdown(provider),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor:   Color.fromARGB(255, 58, 183, 79),
            foregroundColor: Colors.white,
            minimumSize: const Size(
              double.infinity,
              50,
            ),
          ),
          onPressed: _saveExpense,
          child: const Text('Save Expense'),
        ),
      ),
    );
  }

  void _saveExpense() {
    final amountText =
    _amountController.text.trim();

    if (amountText.isEmpty ||
        _selectedCategoryId == null ||
        _selectedTagId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill in all required fields',
          ),
        ),
      );

      return;
    }

    final amount = double.tryParse(amountText);

    if (amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a valid amount',
          ),
        ),
      );

      return;
    }

    final expense = Expense(
      id: widget.initialExpense?.id ??
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),
      amount: amount,
      categoryId: _selectedCategoryId!,
      payee: _payeeController.text.trim(),
      note: _noteController.text.trim(),
      date: _selectedDate,
      tag: _selectedTagId!,
    );

    Provider.of<ExpenseProvider>(
      context,
      listen: false,
    ).addOrUpdateExpense(expense);

    Navigator.pop(context);
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required TextInputType type,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget buildDateField(DateTime selectedDate) {
    return ListTile(
      title: Text(
        'Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}',
      ),
      trailing: const Icon(
        Icons.calendar_today,
      ),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (picked != null) {
          setState(() {
            _selectedDate = picked;
          });
        }
      },
    );
  }

  Widget buildCategoryDropdown(
      ExpenseProvider provider,
      ) {
    final items = provider.categories
        .map(
          (category) => DropdownMenuItem<String>(
        value: category.id,
        child: Text(category.name),
      ),
    )
        .toList();

    items.add(
      const DropdownMenuItem<String>(
        value: 'New',
        child: Text('Add New Category'),
      ),
    );

    return DropdownButtonFormField<String>(
      value: _selectedCategoryId,
      decoration: const InputDecoration(
        labelText: 'Category',
        border: OutlineInputBorder(),
      ),
      items: items,
      onChanged: (newValue) {
        if (newValue == 'New') {
          showDialog(
            context: context,
            builder: (context) {
              return AddCategoryDialog(
                onAdd: (newCategory) {
                  provider.addCategory(
                    newCategory,
                  );

                  setState(() {
                    _selectedCategoryId =
                        newCategory.id;
                  });
                },
              );
            },
          );
        } else {
          setState(() {
            _selectedCategoryId = newValue;
          });
        }
      },
    );
  }

  Widget buildTagDropdown(
      ExpenseProvider provider,
      ) {
    final items = provider.tags
        .map(
          (tag) => DropdownMenuItem<String>(
        value: tag.id,
        child: Text(tag.name),
      ),
    )
        .toList();

    items.add(
      const DropdownMenuItem<String>(
        value: 'New',
        child: Text('Add New Tag'),
      ),
    );

    return DropdownButtonFormField<String>(
      value: _selectedTagId,
      decoration: const InputDecoration(
        labelText: 'Tag',
        border: OutlineInputBorder(),
      ),
      items: items,
      onChanged: (newValue) {
        if (newValue == 'New') {
          showDialog(
            context: context,
            builder: (context) {
              return AddTagDialog(
                onAdd: (newTag) {
                  provider.addTag(newTag);

                  setState(() {
                    _selectedTagId =
                        newTag.id;
                  });
                },
              );
            },
          );
        } else {
          setState(() {
            _selectedTagId = newValue;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _payeeController.dispose();
    _noteController.dispose();

    super.dispose();
  }
}