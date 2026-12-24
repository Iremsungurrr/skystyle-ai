// lib/core/network/dio_client.dart
// Production-ready Dio HTTP client with retry, auth, and logging interceptors.

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_constants.dart';
import '../utils/logger.dart';

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Riverpod provider that exposes a configured [Dio] instance.
final dioClientProvider = Provider<Dio>((ref) {
  return DioClient.instance;
});

// ---------------------------------------------------------------------------
// DioClient
// ---------------------------------------------------------------------------

/// Singleton factory that returns a fully configured [Dio] instance.
class DioClient {
  DioClient._();

  static Dio? _dio;

  /// Returns the singleton [Dio] instance, creating it on first call.
  static Dio get instance {
    _dio ??= _buildDio();
    return _dio!;
  }

  static Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: AppConstants.kConnectTimeout,
        receiveTimeout: AppConstants.kReceiveTimeout,
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.addAll([
      _AuthInterceptor(),
      _RetryInterceptor(dio: dio),
      _buildLogInterceptor(),
    ]);

    return dio;
  }

  static LogInterceptor _buildLogInterceptor() {
    return LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: false,
      responseBody: true,
      error: true,
      logPrint: (object) => AppLogger.logDebug(object.toString()),
    );
  }
}

// ---------------------------------------------------------------------------
// Auth Interceptor
// ---------------------------------------------------------------------------

/// Supabase JWT token'ını Authorization header'ına ekler.
class _AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final session = Supabase.instance.client.auth.currentSession;
      if (session != null && session.accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer ${session.accessToken}';
      }
    } catch (e) {
      AppLogger.logWarning('AuthInterceptor: token eklenemedi – $e');
    }
    handler.next(options);
  }
}

// ---------------------------------------------------------------------------
// Retry Interceptor
// ---------------------------------------------------------------------------

/// Retries up to [AppConstants.kMaxRetries] times on 5xx responses or
/// connection errors, using exponential back-off.
class _RetryInterceptor extends Interceptor {
  _RetryInterceptor({required this.dio});

  final Dio dio;

  static const _retryCountKey = '_retry_count';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final retryCount = (options.extra[_retryCountKey] as int?) ?? 0;

    if (retryCount >= AppConstants.kMaxRetries) {
      return handler.next(err);
    }

    if (!_shouldRetry(err)) {
      return handler.next(err);
    }

    final nextCount = retryCount + 1;
    final delay = _backoffDelay(nextCount);

    AppLogger.logWarning(
      'RetryInterceptor: attempt $nextCount/${AppConstants.kMaxRetries} '
      'after ${delay.inMilliseconds} ms – ${err.message}',
    );

    await Future.delayed(delay);

    options.extra[_retryCountKey] = nextCount;

    try {
      final response = await dio.fetch<dynamic>(options);
      handler.resolve(response);
    } on DioException catch (retryErr) {
      handler.next(retryErr);
    }
  }

  bool _shouldRetry(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return true;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        return statusCode >= 500 && statusCode < 600;
      default:
        return false;
    }
  }

  /// Exponential back-off: delay = base * 2^(attempt-1), jittered ±10 %.
  Duration _backoffDelay(int attempt) {
    final baseMs = AppConstants.kRetryBaseDelay.inMilliseconds;
    final exponential = baseMs * math.pow(2, attempt - 1).toInt();
    final jitter = (exponential * 0.1 * (math.Random().nextDouble() - 0.5)).round();
    return Duration(milliseconds: (exponential + jitter).clamp(0, 30000));
  }
}
