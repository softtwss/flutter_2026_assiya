import 'package:flutter/material.dart';

class SaveUserButton extends StatelessWidget {
  const SaveUserButton({super.key, required this.saving, required this.onSave});

  final bool saving;
  final Future<void> Function() onSave;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: saving ? null : onSave,
      icon: saving
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.save),
      label: Text(saving ? 'Saving...' : 'Save'),
    );
  }
}
