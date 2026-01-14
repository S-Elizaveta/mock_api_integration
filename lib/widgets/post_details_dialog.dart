import 'package:flutter/material.dart';
import '../models/post.dart';
import '../constants/app_constants.dart';

/// Dialog showing detailed information about a post
class PostDetailsDialog extends StatelessWidget {
  final Post post;

  const PostDetailsDialog({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Post #${post.id}'),
      content: SingleChildScrollView(
        child: _buildContent(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(AppConstants.closeButtonLabel),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildField('User ID', '${post.userId}'),
        const SizedBox(height: AppConstants.smallSpacing),
        _buildField('Title', post.title),
        const SizedBox(height: AppConstants.smallSpacing),
        _buildField('Body', post.body),
      ],
    );
  }

  Widget _buildField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(value),
      ],
    );
  }
}
