import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/storage/secure_store.dart';

class CopyTokenTile extends StatelessWidget {
  const CopyTokenTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.copy),
      title: const Text('Copy token to clipboard'),
      onTap: () async {
        final token = await context.read<SecureStore>().readToken();

        if (token == null) return;

        await Clipboard.setData(ClipboardData(text: token));

        if (!context.mounted) return;

        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Token copied')));
      },
    );
  }
}
