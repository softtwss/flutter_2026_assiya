import 'package:flutter/material.dart';

class UsersHeader extends StatelessWidget implements PreferredSizeWidget {
  const UsersHeader({
    super.key,
    required this.loading,
    required this.onRefresh,
    required this.onSettings,
  });

  final bool loading;
  final Future<void> Function() onRefresh;
  final VoidCallback onSettings;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Users'),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: loading
              ? null
              : () async {
                  await onRefresh();
                },
        ),
        IconButton(icon: const Icon(Icons.settings), onPressed: onSettings),
      ],
    );
  }
}
