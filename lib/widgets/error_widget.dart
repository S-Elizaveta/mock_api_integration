import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget displayed when an error occurs
class ErrorDisplayWidget extends StatelessWidget {
  final String errorMessage;
  final int? retryAttempts;
  final VoidCallback onRetry;
  final VoidCallback? onTestError;

  const ErrorDisplayWidget({
    super.key,
    required this.errorMessage,
    this.retryAttempts,
    required this.onRetry,
    this.onTestError,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largeSpacing),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildErrorIcon(),
            const SizedBox(height: AppConstants.largeSpacing),
            _buildErrorTitle(context),
            if (retryAttempts != null && retryAttempts! > 0) ...[
              const SizedBox(height: AppConstants.mediumSpacing),
              _buildRetryBadge(),
            ],
            const SizedBox(height: AppConstants.mediumSpacing),
            _buildErrorMessage(),
            const SizedBox(height: AppConstants.largeSpacing * 1.5),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorIcon() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumSpacing),
      decoration: BoxDecoration(
        color: Colors.red[50],
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.error_outline,
        size: AppConstants.largeIconSize,
        color: Colors.red,
      ),
    );
  }

  Widget _buildErrorTitle(BuildContext context) {
    return Text(
      AppConstants.errorTitle,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.red[900],
          ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildRetryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.mediumSpacing,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.orange[50],
        borderRadius: BorderRadius.circular(AppConstants.pillBorderRadius),
        border: Border.all(color: Colors.orange[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.refresh,
            size: AppConstants.smallIconSize,
            color: Colors.orange[800],
          ),
          const SizedBox(width: 6),
          Text(
            'Retried $retryAttempts time${retryAttempts! > 1 ? 's' : ''}',
            style: TextStyle(
              color: Colors.orange[800],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumSpacing),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      child: Text(
        errorMessage,
        style: TextStyle(
          color: Colors.red[800],
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text(AppConstants.retryButtonLabel),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.largeSpacing,
              vertical: AppConstants.mediumSpacing,
            ),
          ),
        ),
        if (onTestError != null) ...[
          const SizedBox(width: AppConstants.mediumSpacing),
          OutlinedButton.icon(
            onPressed: onTestError,
            icon: const Icon(Icons.bug_report),
            label: const Text(AppConstants.testErrorButtonLabel),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.largeSpacing,
                vertical: AppConstants.mediumSpacing,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
