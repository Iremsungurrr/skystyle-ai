import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/link_import_service.dart';

// ── State ─────────────────────────────────────────────

class LinkImportState {
  const LinkImportState({
    this.result,
    this.isLoading = false,
    this.error,
    this.url,
  });

  final LinkProductInfo? result;
  final bool isLoading;
  final String? error;
  final String? url;

  bool get hasResult => result != null;

  LinkImportState copyWith({
    LinkProductInfo? result,
    bool? isLoading,
    String? error,
    String? url,
    bool clearResult = false,
    bool clearError = false,
  }) =>
      LinkImportState(
        result: clearResult ? null : (result ?? this.result),
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : (error ?? this.error),
        url: url ?? this.url,
      );
}

// ── Notifier ─────────────────────────────────────────

class LinkImportNotifier extends Notifier<LinkImportState> {
  @override
  LinkImportState build() => const LinkImportState();

  final _service = LinkImportService();

  Future<void> fetchFromUrl(String url) async {
    if (url.trim().isEmpty) return;
    state = state.copyWith(
      isLoading: true,
      url: url,
      clearError: true,
      clearResult: true,
    );
    try {
      final result = await _service.fetchProductInfo(url);
      state = state.copyWith(result: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void clear() => state = const LinkImportState();
}

// ── Provider ─────────────────────────────────────────

final linkImportProvider =
    NotifierProvider<LinkImportNotifier, LinkImportState>(
  LinkImportNotifier.new,
);
