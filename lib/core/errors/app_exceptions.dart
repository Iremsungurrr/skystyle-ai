// lib/core/errors/app_exceptions.dart
// Sealed class hierarchy for all application exceptions.

sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

// ---------------------------------------------------------------------------
// Network
// ---------------------------------------------------------------------------

final class NetworkException extends AppException {
  const NetworkException({
    required String message,
    this.statusCode,
  }) : super(message);

  final int? statusCode;

  @override
  String toString() => statusCode != null
      ? 'NetworkException($statusCode): $message'
      : 'NetworkException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NetworkException &&
          other.message == message &&
          other.statusCode == statusCode);

  @override
  int get hashCode => Object.hash(message, statusCode);
}

// ---------------------------------------------------------------------------
// Auth
// ---------------------------------------------------------------------------

final class AuthException extends AppException {
  const AuthException({
    required String message,
    required this.code,
  }) : super(message);

  final String code;

  @override
  String toString() => 'AuthException($code): $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthException &&
          other.message == message &&
          other.code == code);

  @override
  int get hashCode => Object.hash(message, code);
}

// ---------------------------------------------------------------------------
// Firestore
// ---------------------------------------------------------------------------

final class FirestoreException extends AppException {
  const FirestoreException({required String message}) : super(message);

  @override
  String toString() => 'FirestoreException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FirestoreException && other.message == message);

  @override
  int get hashCode => message.hashCode;
}

// ---------------------------------------------------------------------------
// Storage
// ---------------------------------------------------------------------------

final class StorageException extends AppException {
  const StorageException({required String message}) : super(message);

  @override
  String toString() => 'StorageException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StorageException && other.message == message);

  @override
  int get hashCode => message.hashCode;
}

// ---------------------------------------------------------------------------
// Location
// ---------------------------------------------------------------------------

final class LocationException extends AppException {
  const LocationException({required String message}) : super(message);

  @override
  String toString() => 'LocationException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationException && other.message == message);

  @override
  int get hashCode => message.hashCode;
}

// ---------------------------------------------------------------------------
// Weather
// ---------------------------------------------------------------------------

final class WeatherException extends AppException {
  const WeatherException({required String message}) : super(message);

  @override
  String toString() => 'WeatherException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeatherException && other.message == message);

  @override
  int get hashCode => message.hashCode;
}

// ---------------------------------------------------------------------------
// Validation
// ---------------------------------------------------------------------------

final class ValidationException extends AppException {
  const ValidationException({
    required String message,
    this.field,
  }) : super(message);

  final String? field;

  @override
  String toString() => field != null
      ? 'ValidationException($field): $message'
      : 'ValidationException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ValidationException &&
          other.message == message &&
          other.field == field);

  @override
  int get hashCode => Object.hash(message, field);
}

// ---------------------------------------------------------------------------
// Unknown / catch-all
// ---------------------------------------------------------------------------

final class UnknownException extends AppException {
  const UnknownException({required String message}) : super(message);

  @override
  String toString() => 'UnknownException: $message';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnknownException && other.message == message);

  @override
  int get hashCode => message.hashCode;
}
