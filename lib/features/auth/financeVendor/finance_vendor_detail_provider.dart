import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'finance_vendor_repository.dart';
import 'vendor_ledger_row.dart';

class FinanceVendorDetailState {
  final bool loading;

  final Map<String, dynamic>? summary;

  final List<VendorLedgerRow> ledger;

  final String? error;

  const FinanceVendorDetailState({
    this.loading = false,
    this.summary,
    this.ledger = const [],
    this.error,
  });

  FinanceVendorDetailState copyWith({
    bool? loading,
    Map<String, dynamic>? summary,
    List<VendorLedgerRow>? ledger,
    String? error,
  }) {
    return FinanceVendorDetailState(
      loading: loading ?? this.loading,
      summary: summary ?? this.summary,
      ledger: ledger ?? this.ledger,
      error: error,
    );
  }
}

class FinanceVendorDetailNotifier
    extends StateNotifier<
        FinanceVendorDetailState> {
  FinanceVendorDetailNotifier()
      : super(
    const FinanceVendorDetailState(),
  );

  final FinanceVendorRepository _repo =
  FinanceVendorRepository();

  Future<void> load(
      String vendorId) async {
    try {
      state = state.copyWith(
        loading: true,
      );

      final summary =
      await _repo.getVendorSummary(
        vendorId,
      );

      final ledger =
      await _repo.getLedgerRows(
        vendorId,
      );

      state = state.copyWith(
        loading: false,
        summary: summary,
        ledger: ledger,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }
}

/// ======================================================
/// DETAIL PROVIDER
/// ======================================================

final financeVendorDetailProvider =
StateNotifierProvider.autoDispose<FinanceVendorDetailNotifier, FinanceVendorDetailState>((ref) {
    return FinanceVendorDetailNotifier();
  },
);