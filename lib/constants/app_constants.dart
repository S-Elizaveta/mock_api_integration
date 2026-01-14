/// Application-wide constants
class AppConstants {
  AppConstants._();

  // UI Constants
  static const Duration loadingDelay = Duration(milliseconds: 500);
  static const Duration successMessageDuration = Duration(seconds: 3);
  
  // Spacing
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;
  static const double largeSpacing = 24.0;
  static const double mediumSpacing = 16.0;
  static const double smallSpacing = 8.0;
  
  // Icon sizes
  static const double largeIconSize = 64.0;
  static const double mediumIconSize = 20.0;
  static const double smallIconSize = 16.0;
  
  // Border radius
  static const double defaultBorderRadius = 8.0;
  static const double pillBorderRadius = 16.0;
  
  // App strings
  static const String appTitle = 'Mock API App';
  static const String homePageTitle = 'JSONPlaceholder Posts';
  static const String loadingMessage = 'Loading posts...';
  static const String loadingSubtitle = 'Please wait';
  static const String successMessage = 'Posts loaded successfully!';
  static const String errorTitle = 'Oops! Something went wrong';
  static const String noDataMessage = 'No data available';
  static const String noPostsMessage = 'No posts available';
  static const String retryButtonLabel = 'Retry';
  static const String refreshButtonLabel = 'Refresh';
  static const String testErrorButtonLabel = 'Test Error';
  static const String closeButtonLabel = 'Close';
}
