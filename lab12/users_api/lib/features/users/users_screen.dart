import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import 'new_user_screen.dart';
import 'users_model.dart';
import 'widgets/users_header.dart';
import 'widgets/user_tile.dart';
import 'widgets/offline_banner.dart';
import 'widgets/empty_view.dart';
import 'widgets/error_view.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final settings = context.watch<SettingsModel>();

    final users = model.items.where((user) {
      return settings.city == null || user.address.city == settings.city;
    }).toList();

    return Scaffold(
      appBar: UsersHeader(
        loading: model.loading,
        onRefresh: model.load,
        onSettings: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
          );
        },
      ),
      body: Column(
        children: [
          if (model.fromCache)
            OfflineBanner(loading: model.loading, onRetry: model.load),
          if (model.loading && model.items.isNotEmpty)
            const LinearProgressIndicator(),
          Expanded(
            child: model.loading && model.items.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : model.error != null
                ? ErrorView(error: model.error, onRetry: model.load)
                : users.isEmpty
                ? const EmptyView()
                : RefreshIndicator(
                    onRefresh: model.load,
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: users.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (_, index) => UserTile(user: users[index]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const NewUserScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
