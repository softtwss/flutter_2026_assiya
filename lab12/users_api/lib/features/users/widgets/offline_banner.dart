import 'package:flutter/material.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({
    super.key,
    required this.loading,
    required this.onRetry,
  });

  final bool loading;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return MaterialBanner(
      content: const Text('Saved data · no connection'),
      leading: const Icon(Icons.cloud_off),
      actions: [
        TextButton(
          onPressed: loading
              ? null
              : () async {
                  await onRetry();
                },
          child: const Text('Retry'),
        ),
      ],
    );
  }
}
