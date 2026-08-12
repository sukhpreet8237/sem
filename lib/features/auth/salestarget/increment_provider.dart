// ─── lib/features/auth/Employee/increment_provider.dart ───

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/salestarget/increment_repository.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  STATE
// ══════════════════════════════════════════════════════════════════════════════

enum IncrementStatus { idle, loading, success, error }

class IncrementState {
  final IncrementStatus status;
  final Employee? updatedEmployee;
  final String? errorMessage;
  final IncrementErrorType? errorType;

  const IncrementState({
    this.status = IncrementStatus.idle,
    this.updatedEmployee,
    this.errorMessage,
    this.errorType,
  });

  bool get isLoading => status == IncrementStatus.loading;
  bool get isSuccess => status == IncrementStatus.success;
  bool get isError => status == IncrementStatus.error;
  bool get isNetworkError => errorType == IncrementErrorType.network;
  bool get isTimeoutError => errorType == IncrementErrorType.timeout;

  IncrementState copyWith({
    IncrementStatus? status,
    Employee? updatedEmployee,
    String? errorMessage,
    IncrementErrorType? errorType,
  }) =>
      IncrementState(
        status: status ?? this.status,
        updatedEmployee: updatedEmployee ?? this.updatedEmployee,
        errorMessage: errorMessage,
        errorType: errorType,
      );
}

// ══════════════════════════════════════════════════════════════════════════════
//  NOTIFIER
// ══════════════════════════════════════════════════════════════════════════════

class IncrementNotifier extends StateNotifier<IncrementState> {
  final IncrementRepository _repo;

  IncrementNotifier(this._repo) : super(const IncrementState());

  Future<bool> updateIncrement({
    required String employeeId,
    required int increment,
  }) async {
    state = state.copyWith(status: IncrementStatus.loading);
    try {
      final emp = await _repo.updateIncrement(
        employeeId: employeeId,
        increment: increment,
      );
      state = state.copyWith(
        status: IncrementStatus.success,
        updatedEmployee: emp,
      );
      return true;
    } on IncrementException catch (e) {
      state = state.copyWith(
        status: IncrementStatus.error,
        errorMessage: e.message,
        errorType: e.type,
      );
      return false;
    }
  }

  void reset() => state = const IncrementState();
}

// ══════════════════════════════════════════════════════════════════════════════
//  PROVIDER
// ══════════════════════════════════════════════════════════════════════════════

final incrementProvider =
StateNotifierProvider<IncrementNotifier, IncrementState>(
      (ref) => IncrementNotifier(IncrementRepository()),
);