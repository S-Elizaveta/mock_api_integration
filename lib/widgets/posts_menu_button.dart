import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Menu button for posts page actions
class PostsMenuButton extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback onTestError;

  const PostsMenuButton({
    super.key,
    required this.onRefresh,
    required this.onTestError,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: _handleMenuSelection,
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'refresh',
          child: Row(
            children: [
              Icon(Icons.refresh),
              SizedBox(width: AppConstants.smallSpacing),
              Text(AppConstants.refreshButtonLabel),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'test_error',
          child: Row(
            children: [
              Icon(Icons.bug_report),
              SizedBox(width: AppConstants.smallSpacing),
              Text(AppConstants.testErrorButtonLabel),
            ],
          ),
        ),
      ],
    );
  }

  void _handleMenuSelection(String value) {
    switch (value) {
      case 'refresh':
        onRefresh();
        break;
      case 'test_error':
        onTestError();
        break;
    }
  }
}
