import 'package:flutter/material.dart';
import '../models/post.dart';
import '../constants/app_constants.dart';
import 'post_list_item.dart';

/// Widget displaying the list of posts
class PostsList extends StatelessWidget {
  final List<Post> posts;
  final VoidCallback onRefresh;
  final ValueChanged<Post> onPostTap;

  const PostsList({
    super.key,
    required this.posts,
    required this.onRefresh,
    required this.onPostTap,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: Column(
        children: [
          _buildSuccessHeader(),
          Expanded(
            child: _buildPostsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.mediumSpacing),
      color: Colors.green[50],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.green[700],
            size: AppConstants.mediumIconSize,
          ),
          const SizedBox(width: AppConstants.smallSpacing),
          Text(
            '${posts.length} posts loaded',
            style: TextStyle(
              color: Colors.green[700],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsList() {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostListItem(
          post: post,
          onTap: () => onPostTap(post),
        );
      },
    );
  }
}
