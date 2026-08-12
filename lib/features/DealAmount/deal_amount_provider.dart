




import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';

import 'package:sem_group_new/features/DealAmount/deal_amount_repository.dart';
enum DealAmountStatus { idle, loading, success, error }
class DealAmountState {
  final DealAmountStatus status;
  final List<DealAmount> dealAmounts;
  final String? errorMessage;
  final DealAmountErrorType? errorType;
  const DealAmountState({
    this.status = DealAmountStatus.idle,
    this.dealAmounts = const [],
    this.errorMessage,
    this.errorType,
  });
  bool get isLoading => status == DealAmountStatus.loading;
  bool get isSuccess => status == DealAmountStatus.success;
  bool get isError => status == DealAmountStatus.error;
  int get totalDealAmount =>
      dealAmounts.fold(0, (sum, d) => sum + d.totalAmount);
  DealAmountState copyWith({
    DealAmountStatus? status,
    List<DealAmount>? dealAmounts,
    String? errorMessage,
    DealAmountErrorType? errorType,
  }) {
    return DealAmountState(

      status: status ?? this.status,
      dealAmounts: dealAmounts ?? this.dealAmounts,
      errorMessage: errorMessage ?? this.errorMessage,
      errorType: errorType ?? this.errorType,
    );
  }
}
class DealAmountNotifier extends StateNotifier<DealAmountState> {
  final DealAmountRepository _repository;
  DealAmountNotifier(this._repository)
      : super(const DealAmountState());
  // Future<bool> addDealAmounts({
  //   required String exhibitionId,
  //   required String labourId,
  //   required List<DealAmountEntry> entries,
  //   required String remarks,
  // })


  Future<bool> deleteDealAmount(String dealId) async {
    state = state.copyWith(status: DealAmountStatus.loading);

    try {
      await _repository.deleteDealAmount(dealId);

      final updatedList = state.dealAmounts
          .where((deal) => deal.id != dealId)
          .toList();

      state = state.copyWith(
        status: DealAmountStatus.success,
        dealAmounts: updatedList,
      );

      return true;
    } on DealAmountException catch (e) {
      state = state.copyWith(
        status: DealAmountStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );

      return false;
    }
  }


  Future<void> loadDealAmounts({
    required String exhibitionId,
    required String personId,
    required bool isSupervisor,
  }) async {
    state = state.copyWith(
      status: DealAmountStatus.loading,
    );

    try {
      debugPrint(
        "========== LOAD DEAL AMOUNTS ==========",
      );

      debugPrint(
        "EXHIBITION ID => $exhibitionId",
      );

      debugPrint(
        "PERSON ID => $personId",
      );

      debugPrint(
        "IS SUPERVISOR => $isSupervisor",
      );

      // GET all deal amounts of this labour/supervisor
      final allDeals =
      await _repository.getDealAmountsByPerson(
        personId: personId,
        isSupervisor: isSupervisor,
      );

      debugPrint(
        "ALL DEALS COUNT => ${allDeals.length}",
      );

      // Keep only deals belonging to current exhibition
      final filteredDeals = allDeals.where((deal) {
        debugPrint(
          "DEAL ID => ${deal.id} | "
              "DEAL EXHIBITION => ${deal.exhibitionId}",
        );

        return deal.exhibitionId == exhibitionId;
      }).toList();

      debugPrint(
        "FILTERED DEALS COUNT => ${filteredDeals.length}",
      );

      state = state.copyWith(
        status: DealAmountStatus.success,
        dealAmounts: filteredDeals,
      );

      debugPrint(
        "========================================",
      );
    } on DealAmountException catch (e) {
      debugPrint(
        "LOAD DEAL ERROR => ${e.message}",
      );

      state = state.copyWith(
        status: DealAmountStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );
    } catch (e) {
      debugPrint(
        "LOAD DEAL UNKNOWN ERROR => $e",
      );

      state = state.copyWith(
        status: DealAmountStatus.error,
        errorMessage: e.toString(),
        errorType: DealAmountErrorType.unknown,
      );
    }
  }

  Future<bool> updateDealAmount({
    required String dealId,
    required String exhibitionId,
    required String personId,
    required bool isSupervisor,
    required List<DealAmountEntry> entries,
    required String remarks,
  }) async {
    state = state.copyWith(status: DealAmountStatus.loading);

    try {
      final result = await _repository.updateDealAmount(
        dealId: dealId,
        exhibitionId: exhibitionId,
        personId: personId,
        isSupervisor: isSupervisor,
        entries: entries,
        remarks: remarks,
      );

      final updatedList = state.dealAmounts.map((deal) {
        if (deal.id == result.id) {
          return result;
        }
        return deal;
      }).toList();

      state = state.copyWith(
        status: DealAmountStatus.success,
        dealAmounts: updatedList,
      );
      return true;
    } on DealAmountException catch (e) {
      state = state.copyWith(
        status: DealAmountStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );

      return false;
    }
  }

  Future<bool> addDealAmounts({
    required String exhibitionId,
    required String personId,
    required bool isSupervisor,
    required List<DealAmountEntry> entries,
    required String remarks,
  })

  async {
    state = state.copyWith(status: DealAmountStatus.loading);
    try {
      final result = await _repository.addDealAmounts(
        exhibitionId: exhibitionId,
        personId: personId,
        isSupervisor: isSupervisor,
        entries: entries,
        remarks: remarks,
      );

      // final result = await _repository.addDealAmounts(
      //   exhibitionId: exhibitionId,
      //   labourId: labourId,
      //   entries: entries,
      //   remarks: remarks,
      // );
      state = state.copyWith(
        status: DealAmountStatus.success,
        dealAmounts: result,
      );
      return true;
    } on DealAmountException catch (e) {
      state = state.copyWith(
        status: DealAmountStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );
      return false;
    }
  }
  void reset() {
    state = const DealAmountState();
  }
}

final dealAmountProvider = StateNotifierProvider.family<
    DealAmountNotifier,
    DealAmountState,
    String>(
      (ref, exhibitionId) {
    return DealAmountNotifier(DealAmountRepository());
  },
);