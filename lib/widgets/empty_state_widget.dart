import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget displayed when there's no data
class EmptyStateWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRefresh;

  const EmptyStateWidget({
    super.key,
    required this.message,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.inbox,
            size: AppConstants.largeIconSize,
            color: Colors.grey,
          ),
          const SizedBox(height: AppConstants.mediumSpacing),
          Text(
            message,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          if (onRefresh != null) ...[
            const SizedBox(height: AppConstants.mediumSpacing),
            ElevatedButton(
              onPressed: onRefresh,
              child: const Text(AppConstants.refreshButtonLabel),
            ),
          ],
        ],
      ),
    );
  }
}
