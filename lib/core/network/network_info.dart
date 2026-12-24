// lib/core/network/network_info.dart
// Abstraction + implementation for connectivity checking using connectivity_plus.

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// Abstract interface
// ---------------------------------------------------------------------------

abstract class NetworkInfo {
  /// Stream that emits [true] when the device is connected and [false] when not.
  Stream<bool> get isConnected;

  /// One-shot asynchronous connectivity check.
  Future<bool> checkConnectivity();
}

// ---------------------------------------------------------------------------
// Implementation
// ---------------------------------------------------------------------------

class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Stream<bool> get isConnected {
    return _connectivity.onConnectivityChanged.map(_hasConnection);
  }

  @override
  Future<bool> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    return _hasConnection(results);
  }

  /// Returns [true] if any result in [results] is not [ConnectivityResult.none].
  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

/// Exposes a [NetworkInfo] implementation as a Riverpod [Provider].
final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl();
});
