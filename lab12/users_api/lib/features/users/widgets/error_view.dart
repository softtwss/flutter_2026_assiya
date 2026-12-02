import 'package:flutter/material.dart';

import '../../../core/api/api_exception.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final ApiException? error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final message = switch (error) {
      NoConnectionException() => 'No connection',
      NotFoundException() => 'Not found',
      UnauthorizedException() => 'Unauthorized',
      ServerException(:final status) => 'Server error: $status',
      BadResponseException() => 'Invalid response',
      null => 'Unknown error',
    };

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cloud_off, size: 64),
          const SizedBox(height: 16),
          Text(message),
          if (error is NoConnectionException)
            const Text('Offline — no saved data available'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () async {
              await onRetry();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
