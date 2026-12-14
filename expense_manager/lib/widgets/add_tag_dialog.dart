import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tag.dart';
import '../providers/expense_provider.dart';

class AddTagDialog extends StatefulWidget {
  final Function(Tag) onAdd;

  const AddTagDialog({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddTagDialog> createState() =>
      _AddTagDialogState();
}

class _AddTagDialogState
    extends State<AddTagDialog> {
  final TextEditingController _controller =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Tag'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          labelText: 'Tag Name',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final name = _controller.text.trim();

            if (name.isEmpty) {
              return;
            }

            final newTag = Tag(
              id: DateTime.now()
                  .millisecondsSinceEpoch
                  .toString(),
              name: name,
            );

            widget.onAdd(newTag);

            Provider.of<ExpenseProvider>(
              context,
              listen: false,
            ).addTag(newTag);

            _controller.clear();

            Navigator.of(context).pop();
          },
          child: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
