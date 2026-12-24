// lib/core/errors/failures.dart
// Domain-layer Failure sealed class, mirroring the AppException hierarchy.
// Uses Equatable so failures can be compared in tests and state notifiers.

import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

// ---------------------------------------------------------------------------
// Network
// ---------------------------------------------------------------------------

final class NetworkFailure extends Failure {
  const NetworkFailure({
    required String message,
    this.statusCode,
  }) : super(message);

  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];

  @override
  String toString() => statusCode != null
      ? 'NetworkFailure($statusCode): $message'
      : 'NetworkFailure: $message';
}

// ---------------------------------------------------------------------------
// Auth
// ---------------------------------------------------------------------------

final class AuthFailure extends Failure {
  const AuthFailure({
    required String message,
    required this.code,
  }) : super(message);

  final String code;

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() => 'AuthFailure($code): $message';
}

// ---------------------------------------------------------------------------
// Firestore
// ---------------------------------------------------------------------------

final class FirestoreFailure extends Failure {
  const FirestoreFailure({required String message}) : super(message);

  @override
  String toString() => 'FirestoreFailure: $message';
}

// ---------------------------------------------------------------------------
// Storage
// ---------------------------------------------------------------------------

final class StorageFailure extends Failure {
  const StorageFailure({required String message}) : super(message);

  @override
  String toString() => 'StorageFailure: $message';
}

// ---------------------------------------------------------------------------
// Location
// ---------------------------------------------------------------------------

final class LocationFailure extends Failure {
  const LocationFailure({required String message}) : super(message);

  @override
  String toString() => 'LocationFailure: $message';
}

// ---------------------------------------------------------------------------
// Weather
// ---------------------------------------------------------------------------

final class WeatherFailure extends Failure {
  const WeatherFailure({required String message}) : super(message);

  @override
  String toString() => 'WeatherFailure: $message';
}

// ---------------------------------------------------------------------------
// Validation
// ---------------------------------------------------------------------------

final class ValidationFailure extends Failure {
  const ValidationFailure({
    required String message,
    this.field,
  }) : super(message);

  final String? field;

  @override
  List<Object?> get props => [message, field];

  @override
  String toString() => field != null
      ? 'ValidationFailure($field): $message'
      : 'ValidationFailure: $message';
}

// ---------------------------------------------------------------------------
// Unknown / catch-all
// ---------------------------------------------------------------------------

final class UnknownFailure extends Failure {
  const UnknownFailure({required String message}) : super(message);

  @override
  String toString() => 'UnknownFailure: $message';
}
