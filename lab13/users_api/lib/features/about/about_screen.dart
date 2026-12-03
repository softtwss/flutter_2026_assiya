import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../../core/env.dart';

import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final Future<PackageInfo> _info;

  @override
  void initState() {
    super.initState();
    _info = PackageInfo.fromPlatform();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: _info,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Unable to read app info'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final info = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Icon(Icons.people_alt_rounded, size: 80),
              const SizedBox(height: 20),
              Text(
                info.appName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const Divider(),
              ListTile(
                title: const Text('Version'),
                subtitle: Text(info.version),
              ),
              ListTile(
                title: const Text('Build number'),
                subtitle: Text(info.buildNumber),
              ),
              ListTile(
                title: const Text('Application ID'),
                subtitle: Text(info.packageName),
              ),
              const ListTile(
                title: Text('Build mode'),
                subtitle: Text(
                  kReleaseMode
                      ? 'release'
                      : kProfileMode
                      ? 'profile'
                      : 'debug',
                ),
              ),
              const ListTile(
                title: Text('Environment'),
                subtitle: Text(Env.name),
              ),
              const ListTile(title: Text('API Host'), subtitle: Text(Env.host)),
              ListTile(
                title: const Text('Licenses'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(context: context),
              ),
              const ListTile(
                title: Text('Developer'),
                subtitle: Text('Assiya | KBTU'),
              ),
            ],
          );
        },
      ),
    );
  }
}
