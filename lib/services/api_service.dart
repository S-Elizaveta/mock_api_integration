import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/post.dart';

/// Service class for handling API calls to JSONPlaceholder
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String _postsEndpoint = '/posts';
  static const String _invalidEndpoint = '/invalid-endpoint';
  
  static const int _maxRetries = 3;
  static const int _baseDelayMs = 1000;
  static const int _maxJitterMs = 500;
  static const int _httpSuccessCode = 200;
  static const int _clientErrorStart = 400;
  static const int _serverErrorStart = 500;
  
  static final Random _random = Random();

  /// Fetches all posts from the API with automatic retry logic
  /// 
  /// [simulateError] - If true, uses an invalid endpoint to simulate errors
  /// [maxRetries] - Maximum number of retry attempts (default: 3)
  /// 
  /// Throws [ApiException] if all retry attempts fail
  Future<List<Post>> fetchPosts({
    bool simulateError = false,
    int maxRetries = _maxRetries,
  }) async {
    final endpoint = simulateError ? _invalidEndpoint : _postsEndpoint;
    final uri = Uri.parse('$_baseUrl$endpoint');

    int attempt = 0;
    ApiException? lastException;

    while (attempt <= maxRetries) {
      try {
        final response = await http.get(uri);
        
        if (_isSuccessResponse(response.statusCode)) {
          return _parsePostsResponse(response.body);
        }
        
        lastException = _handleErrorResponse(response.statusCode);
      } on FormatException catch (e) {
        throw ApiException('Failed to parse response: ${e.message}');
      } on http.ClientException catch (e) {
        lastException = ApiException('Network error: ${e.message}');
      } catch (e) {
        if (e is ApiException) rethrow;
        lastException = ApiException('Unexpected error: ${e.toString()}');
      }

      if (_shouldStopRetrying(attempt, maxRetries)) {
        throw _createFinalException(lastException, attempt);
      }

      await _waitBeforeRetry(attempt);
      attempt++;
    }

    throw _createFinalException(lastException, attempt);
  }

  bool _isSuccessResponse(int statusCode) {
    return statusCode == _httpSuccessCode;
  }

  bool _isClientError(int statusCode) {
    return statusCode >= _clientErrorStart && statusCode < _serverErrorStart;
  }

  ApiException _handleErrorResponse(int statusCode) {
    final message = 'Failed to fetch posts: HTTP $statusCode';
    
    if (_isClientError(statusCode)) {
      throw ApiException(message, statusCode: statusCode);
    }
    
    return ApiException(message, statusCode: statusCode);
  }

  bool _shouldStopRetrying(int attempt, int maxRetries) {
    return attempt >= maxRetries;
  }

  ApiException _createFinalException(ApiException? lastException, int attempt) {
    if (lastException != null) {
      return ApiException(
        lastException.message,
        statusCode: lastException.statusCode,
        retryAttempts: attempt,
      );
    }
    
    return ApiException(
      'Failed after $_maxRetries retry attempts',
      retryAttempts: attempt,
    );
  }

  Future<void> _waitBeforeRetry(int attempt) async {
    final delayMs = _calculateDelay(attempt);
    await Future.delayed(Duration(milliseconds: delayMs));
  }

  /// Calculates delay with exponential backoff and jitter
  /// 
  /// Formula: baseDelay * (2^attempt) + random jitter
  int _calculateDelay(int attempt) {
    final exponentialDelay = _baseDelayMs * pow(2, attempt).toInt();
    final jitter = _random.nextInt(_maxJitterMs);
    return exponentialDelay + jitter;
  }

  /// Parses the JSON response into a list of Post objects
  List<Post> _parsePostsResponse(String responseBody) {
    try {
      final dynamic jsonData = json.decode(responseBody);
      
      if (jsonData is! List) {
        throw FormatException('Expected a list, got ${jsonData.runtimeType}');
      }

      return jsonData
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
    } on FormatException {
      rethrow;
    } catch (e) {
      throw FormatException('Failed to parse posts: $e');
    }
  }
}

/// Custom exception class for API-related errors
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final int? retryAttempts;

  ApiException(
    this.message, {
    this.statusCode,
    this.retryAttempts,
  });

  @override
  String toString() {
    final buffer = StringBuffer('ApiException: $message');
    if (statusCode != null) {
      buffer.write(' (Status: $statusCode)');
    }
    if (retryAttempts != null && retryAttempts! > 0) {
      buffer.write(' (Retried $retryAttempts times)');
    }
    return buffer.toString();
  }
}
