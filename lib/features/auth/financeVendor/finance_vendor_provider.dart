import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'finance_vendor_model.dart';
import 'finance_vendor_repository.dart';
import 'vendor_ledger_row.dart';

/// ======================================================
/// STATE
/// ======================================================

class FinanceVendorState {
  final bool loading;

  final List<FinanceVendor> vendors;

  final String? error;

  const FinanceVendorState({
    this.loading = false,
    this.vendors = const [],
    this.error,
  });

  FinanceVendorState copyWith({
    bool? loading,
    List<FinanceVendor>? vendors,
    String? error,
  }) {
    return FinanceVendorState(
      loading: loading ?? this.loading,
      vendors: vendors ?? this.vendors,
      error: error,
    );
  }
}

/// ======================================================
/// LIST PROVIDER
/// ======================================================

class FinanceVendorNotifier
    extends StateNotifier<FinanceVendorState> {
  FinanceVendorNotifier()
      : super(const FinanceVendorState());

  final FinanceVendorRepository _repo =
  FinanceVendorRepository();

  Future<void> load() async {
    try {
      state = state.copyWith(
        loading: true,
      );

      final data =
      await _repo.getFinanceVendors();

      state = state.copyWith(
        loading: false,
        vendors: data,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    await load();
  }

  Future<bool> createVendorEntry({
    required String vendorId,
    required String taxableAmount,
    required String rate,
    required String date,
  }) async {
    final result =
    await _repo.createFinanceVendor(
      vendorId: vendorId,
      taxableAmount: taxableAmount,
      rate: rate,
      date: date,
    );

    if (result) {
      await load();
    }

    return result;
  }

  Future<bool> addPayment({
    required String vendorId,
    required String paidAmount,
    required String paidDate,
  }) async {
    final result =
    await _repo.addVendorPayment(
      vendorId: vendorId,
      paidAmount: paidAmount,
      paidDate: paidDate,
    );

    if (result) {
      await load();
    }

    return result;
  }
}

/// ======================================================
/// MAIN PROVIDER
/// ======================================================

final financeVendorProvider =
StateNotifierProvider<FinanceVendorNotifier, FinanceVendorState>((ref) {
    return FinanceVendorNotifier();
  },
);