import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import 'user.dart';
import 'widgets/user_detail_header.dart';
import 'widgets/user_contact_details.dart';
import 'widgets/user_address_details.dart';
import 'widgets/copy_token_tile.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  Future<void> _open(BuildContext context, Uri uri) async {
    bool opened = false;

    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }

    if (!context.mounted) return;

    if (!opened) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('No app can open this')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          UserDetailHeader(name: user.name),
          UserContactDetails(user: user, onOpen: (uri) => _open(context, uri)),
          UserAddressDetails(user: user),
          if (kDebugMode) ...[const Divider(), const CopyTokenTile()],
        ],
      ),
    );
  }
}
