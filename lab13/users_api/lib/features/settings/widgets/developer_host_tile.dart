import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/api_client.dart';
import '../../../core/env.dart';
import '../../users/users_model.dart';

class DeveloperHostTile extends StatefulWidget {
  const DeveloperHostTile({super.key});

  @override
  State<DeveloperHostTile> createState() => _DeveloperHostTileState();
}

class _DeveloperHostTileState extends State<DeveloperHostTile> {
  Future<void> _changeHost() async {
    final api = context.read<ApiClient>();
    final users = context.read<UsersModel>();

    String value = api.host;

    final selected = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('API Host'),
        content: TextFormField(
          initialValue: value,
          decoration: const InputDecoration(
            labelText: 'Hostname',
            hintText: 'jsonplaceholder.typicode.com',
          ),
          onChanged: (text) => value = text.trim(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, Env.host),
            child: const Text('Reset'),
          ),
          FilledButton(
            onPressed: () {
              if (RegExp(r'^[a-zA-Z0-9.-]+$').hasMatch(value)) {
                Navigator.pop(dialogContext, value);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (selected == null || !mounted) return;

    await SharedPreferencesAsync().setString('developerApiHost', selected);

    if (!mounted) return;

    setState(() => api.host = selected);

    await users.load();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.developer_mode),
      title: const Text('Developer: API host'),
      subtitle: Text(context.read<ApiClient>().host),
      onTap: _changeHost,
    );
  }
}
