import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/post.dart';
import '../services/api_service.dart' show ApiException;
import 'empty_state_widget.dart';
import 'error_widget.dart';
import 'loading_widget.dart';
import 'posts_list.dart';

/// Body widget that handles the FutureBuilder and displays appropriate state
class PostsBody extends StatelessWidget {
  final Future<List<Post>> postsFuture;
  final VoidCallback onRefresh;
  final VoidCallback onTestError;
  final ValueChanged<Post> onPostTap;

  const PostsBody({
    super.key,
    required this.postsFuture,
    required this.onRefresh,
    required this.onTestError,
    required this.onPostTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Post>>(
      future: postsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingWidget();
        }

        if (snapshot.hasError) {
          return ErrorStateWidget(
            error: snapshot.error,
            onRetry: onRefresh,
            onTestError: onTestError,
          );
        }

        if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          return SuccessStateWidget(
            posts: snapshot.data!,
            onRefresh: onRefresh,
            onPostTap: onPostTap,
          );
        }

        return EmptyStateWidget(
          message: AppConstants.noDataMessage,
          onRefresh: onRefresh,
        );
      },
    );
  }
}

/// Widget that displays the error state
class ErrorStateWidget extends StatelessWidget {
  final Object? error;
  final VoidCallback onRetry;
  final VoidCallback onTestError;

  const ErrorStateWidget({
    super.key,
    required this.error,
    required this.onRetry,
    required this.onTestError,
  });

  @override
  Widget build(BuildContext context) {
    if (error == null) {
      return ErrorDisplayWidget(
        errorMessage: 'Unknown error occurred',
        onRetry: onRetry,
        onTestError: onTestError,
      );
    }

    final errorMessage = error is ApiException
        ? (error as ApiException).message
        : error.toString();
    final retryAttempts = error is ApiException 
        ? (error as ApiException).retryAttempts 
        : null;

    return ErrorDisplayWidget(
      errorMessage: errorMessage,
      retryAttempts: retryAttempts,
      onRetry: onRetry,
      onTestError: onTestError,
    );
  }
}

/// Widget that displays the success state with posts
class SuccessStateWidget extends StatelessWidget {
  final List<Post> posts;
  final VoidCallback onRefresh;
  final ValueChanged<Post> onPostTap;

  const SuccessStateWidget({
    super.key,
    required this.posts,
    required this.onRefresh,
    required this.onPostTap,
  });

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return EmptyStateWidget(
        message: AppConstants.noPostsMessage,
        onRefresh: onRefresh,
      );
    }

    return PostsList(
      posts: posts,
      onRefresh: onRefresh,
      onPostTap: onPostTap,
    );
  }
}
