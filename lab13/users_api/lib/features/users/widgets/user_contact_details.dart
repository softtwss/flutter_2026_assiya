import 'package:flutter/material.dart';

import '../user.dart';

class UserContactDetails extends StatelessWidget {
  const UserContactDetails({
    super.key,
    required this.user,
    required this.onOpen,
  });

  final User user;
  final Future<void> Function(Uri) onOpen;

  @override
  Widget build(BuildContext context) {
    final website = user.website;

    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.alternate_email),
          title: Text(user.username),
          subtitle: const Text('Username'),
        ),
        ListTile(
          leading: const Icon(Icons.email),
          title: Text(user.email),
          subtitle: const Text('Email'),
          onTap: () async {
            await onOpen(Uri(scheme: 'mailto', path: user.email));
          },
        ),
        ListTile(
          leading: const Icon(Icons.phone),
          title: Text(user.phone),
          subtitle: const Text('Phone'),
          onTap: () async {
            await onOpen(Uri(scheme: 'tel', path: user.phoneDigits));
          },
        ),
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(website ?? 'No website'),
          subtitle: const Text('Website'),
          onTap: website == null
              ? null
              : () async {
                  final url =
                      website.startsWith('https://') ||
                          website.startsWith('http://')
                      ? website
                      : 'https://$website';

                  await onOpen(Uri.parse(url));
                },
        ),
      ],
    );
  }
}
