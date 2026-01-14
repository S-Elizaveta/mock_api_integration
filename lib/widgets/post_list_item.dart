import 'package:flutter/material.dart';
import '../models/post.dart';
import '../constants/app_constants.dart';

/// Widget representing a single post in the list
class PostListItem extends StatelessWidget {
  final Post post;
  final VoidCallback onTap;

  const PostListItem({
    super.key,
    required this.post,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.mediumSpacing,
        vertical: AppConstants.defaultMargin,
      ),
      elevation: 2,
      child: ListTile(
        leading: _buildAvatar(),
        title: _buildTitle(),
        subtitle: _buildSubtitle(),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Widget _buildAvatar() {
    return CircleAvatar(
      backgroundColor: Colors.deepPurple[100],
      child: Text(
        '${post.id}',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      post.title,
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      post.body,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
