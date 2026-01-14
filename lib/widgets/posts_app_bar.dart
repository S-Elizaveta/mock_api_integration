import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'posts_menu_button.dart';

/// App bar for the posts page
class PostsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onRefresh;
  final VoidCallback onTestError;

  const PostsAppBar({
    super.key,
    required this.title,
    required this.onRefresh,
    required this.onTestError,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text(title),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: onRefresh,
          tooltip: AppConstants.refreshButtonLabel,
        ),
        PostsMenuButton(
          onRefresh: onRefresh,
          onTestError: onTestError,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
