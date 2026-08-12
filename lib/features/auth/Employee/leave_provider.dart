// ─── lib/features/auth/Employee/leave_provider.dart ───

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/Employee/Leavemodel.dart';
import 'package:sem_group_new/features/auth/Employee/leave_repository.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  1. LEAVE FETCH STATE  (get by month)
// ══════════════════════════════════════════════════════════════════════════════

enum LeaveLoadStatus { idle, loading, loaded, empty, error }

class LeaveMonthState {
  final LeaveLoadStatus status;
  final LeaveRecord? record;
  final String? errorMessage;
  final LeaveErrorType? errorType;
  final int month;
  final int year;

  const LeaveMonthState({
    this.status = LeaveLoadStatus.idle,
    this.record,
    this.errorMessage,
    this.errorType,
    required this.month,
    required this.year,
  });

  bool get isLoading => status == LeaveLoadStatus.loading;
  bool get isLoaded => status == LeaveLoadStatus.loaded;
  bool get isEmpty => status == LeaveLoadStatus.empty;
  bool get isError => status == LeaveLoadStatus.error;
  bool get isNetworkError => errorType == LeaveErrorType.network;

  LeaveMonthState copyWith({
    LeaveLoadStatus? status,
    LeaveRecord? record,
    String? errorMessage,
    LeaveErrorType? errorType,
    int? month,
    int? year,
  }) =>
      LeaveMonthState(
        status: status ?? this.status,
        record: record ?? this.record,
        errorMessage: errorMessage,
        errorType: errorType,
        month: month ?? this.month,
        year: year ?? this.year,
      );
}

class LeaveMonthNotifier extends StateNotifier<LeaveMonthState> {
  final LeaveRepository _repo;
  final String employeeId;

  LeaveMonthNotifier(this._repo, this.employeeId)
      : super(LeaveMonthState(
    month: DateTime.now().month,
    year: DateTime.now().year,
  )) {
    fetch();
  }

  Future<void> fetch({int? month, int? year}) async {
    final m = month ?? state.month;
    final y = year ?? state.year;

    state = state.copyWith(
      status: LeaveLoadStatus.loading,
      month: m,
      year: y,
    );

    try {
      final record = await _repo.getLeavesByMonth(
        employeeId: employeeId,
        month: m,
        year: y,
      );

      state = state.copyWith(
        status: record == null ? LeaveLoadStatus.empty : LeaveLoadStatus.loaded,
        record: record,
        errorMessage: null,
        errorType: null,
      );
    } on LeaveException catch (e) {
      state = state.copyWith(
        status: LeaveLoadStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );
    }
  }

  /// Called after successfully entering a leave — updates state locally
  void applyNewRecord(LeaveRecord record) {
    state = state.copyWith(
      status: LeaveLoadStatus.loaded,
      record: record,
    );
  }
}

/// Family keyed by employeeId — one notifier per employee
final leaveMonthProvider = StateNotifierProvider.family<LeaveMonthNotifier,
    LeaveMonthState, String>(
      (ref, employeeId) => LeaveMonthNotifier(LeaveRepository(), employeeId),
);

// ══════════════════════════════════════════════════════════════════════════════
//  2. ENTER LEAVE STATE  (post)
// ══════════════════════════════════════════════════════════════════════════════

enum EnterLeaveStatus { idle, loading, success, error }

class EnterLeaveState {
  final EnterLeaveStatus status;
  final LeaveRecord? result;
  final String? errorMessage;
  final LeaveErrorType? errorType;

  const EnterLeaveState({
    this.status = EnterLeaveStatus.idle,
    this.result,
    this.errorMessage,
    this.errorType,
  });

  bool get isLoading => status == EnterLeaveStatus.loading;
  bool get isSuccess => status == EnterLeaveStatus.success;
  bool get isError => status == EnterLeaveStatus.error;
  bool get isNetworkError => errorType == LeaveErrorType.network;
  bool get isTimeoutError => errorType == LeaveErrorType.timeout;

  EnterLeaveState copyWith({
    EnterLeaveStatus? status,
    LeaveRecord? result,
    String? errorMessage,
    LeaveErrorType? errorType,
  }) =>
      EnterLeaveState(
        status: status ?? this.status,
        result: result ?? this.result,
        errorMessage: errorMessage,
        errorType: errorType,
      );
}

class EnterLeaveNotifier extends StateNotifier<EnterLeaveState> {
  final LeaveRepository _repo;

  EnterLeaveNotifier(this._repo) : super(const EnterLeaveState());

  Future<bool> enterLeave({
    required String employeeId,
    required int month,
    required int year,
    required String date,
    required String reason,
  }) async {
    state = state.copyWith(status: EnterLeaveStatus.loading);
    try {
      final record = await _repo.enterLeave(
        employeeId: employeeId,
        month: month,
        year: year,
        date: date,
        reason: reason,
      );
      state = state.copyWith(
          status: EnterLeaveStatus.success, result: record);
      return true;
    } on LeaveException catch (e) {
      state = state.copyWith(
          status: EnterLeaveStatus.error,
          errorMessage: e.message,
          errorType: e.type);
      return false;
    }
  }

  void reset() => state = const EnterLeaveState();
}

final enterLeaveProvider =
StateNotifierProvider<EnterLeaveNotifier, EnterLeaveState>(
      (ref) => EnterLeaveNotifier(LeaveRepository()),
);