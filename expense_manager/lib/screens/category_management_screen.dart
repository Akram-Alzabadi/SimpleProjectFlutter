import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../widgets/add_category_dialog.dart';

class CategoryManagementScreen
    extends StatelessWidget {
  const CategoryManagementScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Category Management',
        ),
        backgroundColor:   Color.fromARGB(255, 58, 183, 79),
        foregroundColor: Colors.white,
      ),
      body: Consumer<ExpenseProvider>(
        builder: (
            context,
            provider,
            child,
            ) {
          return ListView.builder(
            itemCount: provider.categories.length,
            itemBuilder: (
                context,
                index,
                ) {
              final category =
              provider.categories[index];

              return ListTile(
                title: Text(category.name),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    provider.deleteCategory(
                      category.id,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton:
      FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AddCategoryDialog(
                onAdd: (newCategory) {
                  Provider.of<ExpenseProvider>(
                    context,
                    listen: false,
                  ).addCategory(newCategory);
                },
              );
            },
          );
        },
        tooltip: 'Add New Category',
        child: const Icon(Icons.add),
      ),
    );
  }
}