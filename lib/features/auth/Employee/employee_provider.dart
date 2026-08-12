// // ─── lib/features/auth/viewmodel/employee_provider.dart ───
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
// import 'package:sem_group_new/features/auth/Employee/employee_repository.dart';
//
// // ── State ──────────────────────────────────────────────────────────────────
//
// enum CreateEmployeeStatus { idle, loading, success, error }
//
// class CreateEmployeeState {
//   final CreateEmployeeStatus status;
//   final Employee? createdEmployee;
//   final String? errorMessage;
//   final EmployeeErrorType? errorType;
//
//   const CreateEmployeeState({
//     this.status = CreateEmployeeStatus.idle,
//     this.createdEmployee,
//     this.errorMessage,
//     this.errorType,
//   });
//
//   bool get isLoading => status == CreateEmployeeStatus.loading;
//   bool get isSuccess => status == CreateEmployeeStatus.success;
//   bool get isError => status == CreateEmployeeStatus.error;
//   bool get isNetworkError => errorType == EmployeeErrorType.network;
//   bool get isTimeoutError => errorType == EmployeeErrorType.timeout;
//
//   CreateEmployeeState copyWith({
//     CreateEmployeeStatus? status,
//     Employee? createdEmployee,
//     String? errorMessage,
//     EmployeeErrorType? errorType,
//   }) =>
//       CreateEmployeeState(
//         status: status ?? this.status,
//         createdEmployee: createdEmployee ?? this.createdEmployee,
//         errorMessage: errorMessage,
//         errorType: errorType,
//       );
// }
//
// // ── Notifier ───────────────────────────────────────────────────────────────
//
// class CreateEmployeeNotifier extends StateNotifier<CreateEmployeeState> {
//   final EmployeeRepository _repo;
//
//   CreateEmployeeNotifier(this._repo) : super(const CreateEmployeeState());
//
//   Future<bool> createEmployee({
//     required String name,
//     required String phone,
//     required String email,
//     required String gender,
//     required String joiningDate,
//     required String company,
//     required int currentSalary,
//     required String status,
//     required AccountDetails accountDetails,
//     String? panCardPath,
//     String? aadhaarCardPath,
//     String? photoPath,
//   }) async {
//     state = state.copyWith(status: CreateEmployeeStatus.loading);
//
//     try {
//       final employee = await _repo.createEmployee(
//         name: name,
//         phone: phone,
//         email: email,
//         gender: gender,
//         joiningDate: joiningDate,
//         company: company,
//         currentSalary: currentSalary,
//         status: status,
//         accountDetails: accountDetails,
//         panCardPath: panCardPath,
//         aadhaarCardPath: aadhaarCardPath,
//         photoPath: photoPath,
//       );
//
//       state = state.copyWith(
//         status: CreateEmployeeStatus.success,
//         createdEmployee: employee,
//       );
//       return true;
//     } on EmployeeException catch (e) {
//       state = state.copyWith(
//         status: CreateEmployeeStatus.error,
//         errorMessage: e.message,
//         errorType: e.type,
//       );
//       return false;
//     }
//   }
//
//   void reset() => state = const CreateEmployeeState();
// }
//
// // ── Provider ───────────────────────────────────────────────────────────────
//
// final createEmployeeProvider =
// StateNotifierProvider<CreateEmployeeNotifier, CreateEmployeeState>(
//       (ref) => CreateEmployeeNotifier(EmployeeRepository()),
// );











// ─── lib/features/auth/Employee/employee_provider.dart ───

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/Employee/employee_model.dart';
import 'package:sem_group_new/features/auth/Employee/employee_repository.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  1. EMPLOYEE LIST PROVIDER
// ══════════════════════════════════════════════════════════════════════════════

class EmployeeListNotifier extends StateNotifier<AsyncValue<List<Employee>>> {
  final EmployeeRepository _repo;

  EmployeeListNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final list = await _repo.getAllEmployees();
      state = AsyncValue.data(list);
    } on EmployeeException catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// Prepend newly created employee — no re-fetch needed
  void addEmployee(Employee emp) {
    state.whenData((list) => state = AsyncValue.data([emp, ...list]));
  }

  /// Replace updated employee in list — no re-fetch needed
  void updateEmployee(Employee updated) {
    state.whenData((list) {
      state = AsyncValue.data([
        for (final e in list)
          if (e.id == updated.id) updated else e,
      ]);
    });
  }

  /// Deletes on the server, then removes locally — no re-fetch needed.
  /// Returns true on success so the caller can show a toast/navigate.
  Future<bool> deleteEmployee(String id) async {
    try {
      await _repo.deleteEmployee(id);
      state.whenData((list) {
        state = AsyncValue.data(
          list.where((e) => e.id != id).toList(),
        );
      });
      return true;
    } on EmployeeException {
      return false;
    }
  }
}

final employeeListProvider =
StateNotifierProvider<EmployeeListNotifier, AsyncValue<List<Employee>>>(
      (ref) => EmployeeListNotifier(EmployeeRepository()),
);

// ══════════════════════════════════════════════════════════════════════════════
//  2. EMPLOYEE DETAIL PROVIDER  (family keyed by id)
// ══════════════════════════════════════════════════════════════════════════════

final employeeDetailProvider =
FutureProvider.family<Employee, String>((ref, id) async {
  return EmployeeRepository().getEmployeeById(id);
});

// ══════════════════════════════════════════════════════════════════════════════
//  3. SHARED FORM STATE
// ══════════════════════════════════════════════════════════════════════════════

enum EmployeeFormStatus { idle, loading, success, error }

class EmployeeFormState {
  final EmployeeFormStatus status;
  final Employee? _result;
  final String? errorMessage;
  final EmployeeErrorType? errorType;

  const EmployeeFormState({
    this.status = EmployeeFormStatus.idle,
    Employee? result,
    this.errorMessage,
    this.errorType,
  }) : _result = result;

  // ── Status helpers ───────────────────────────────────────────────
  bool get isLoading => status == EmployeeFormStatus.loading;
  bool get isSuccess => status == EmployeeFormStatus.success;
  bool get isError => status == EmployeeFormStatus.error;
  bool get isNetworkError => errorType == EmployeeErrorType.network;
  bool get isTimeoutError => errorType == EmployeeErrorType.timeout;

  // ── Result accessors (both names work) ──────────────────────────
  /// Used by CreateEmployeeScreen
  Employee? get createdEmployee => _result;

  /// Used by EditEmployeeScreen
  Employee? get result => _result;

  EmployeeFormState copyWith({
    EmployeeFormStatus? status,
    Employee? result,
    String? errorMessage,
    EmployeeErrorType? errorType,
  }) =>
      EmployeeFormState(
        status: status ?? this.status,
        result: result ?? _result,
        errorMessage: errorMessage,
        errorType: errorType,
      );
}

// ══════════════════════════════════════════════════════════════════════════════
//  4. CREATE NOTIFIER
// ══════════════════════════════════════════════════════════════════════════════

class CreateEmployeeNotifier extends StateNotifier<EmployeeFormState> {
  final EmployeeRepository _repo;

  CreateEmployeeNotifier(this._repo) : super(const EmployeeFormState());

  /// Matches the call in CreateEmployeeScreen:
  ///   ref.read(createEmployeeProvider.notifier).createEmployee(...)
  Future<bool> createEmployee({
    required String name,
    required String phone,
    required String email,
    required String gender,
    required String joiningDate,
    required String company,
    required int currentSalary,
    required String status,
    required AccountDetails accountDetails,
    String? panCardPath,
    String? aadhaarCardPath,
    String? photoPath,
  }) async {
    state = state.copyWith(status: EmployeeFormStatus.loading);
    try {
      final emp = await _repo.createEmployee(
        name: name,
        phone: phone,
        email: email,
        gender: gender,
        joiningDate: joiningDate,
        company: company,
        currentSalary: currentSalary,
        status: status,
        accountDetails: accountDetails,
        panCardPath: panCardPath,
        aadhaarCardPath: aadhaarCardPath,
        photoPath: photoPath,
      );
      state = state.copyWith(
          status: EmployeeFormStatus.success, result: emp);
      return true;
    } on EmployeeException catch (e) {
      state = state.copyWith(
          status: EmployeeFormStatus.error,
          errorMessage: e.message,
          errorType: e.type);
      return false;
    }
  }

  void reset() => state = const EmployeeFormState();
}

final createEmployeeProvider =
StateNotifierProvider<CreateEmployeeNotifier, EmployeeFormState>(
      (ref) => CreateEmployeeNotifier(EmployeeRepository()),
);

// ══════════════════════════════════════════════════════════════════════════════
//  5. UPDATE NOTIFIER
// ══════════════════════════════════════════════════════════════════════════════

class UpdateEmployeeNotifier extends StateNotifier<EmployeeFormState> {
  final EmployeeRepository _repo;

  UpdateEmployeeNotifier(this._repo) : super(const EmployeeFormState());

  /// Matches the call in EditEmployeeScreen:
  ///   ref.read(updateEmployeeProvider.notifier).update(...)
  Future<bool> update({
    required String id,
    required String name,
    required String phone,
    required String email,
    required String gender,
    required String joiningDate,
    required String company,
    required int currentSalary,
    required String status,
    required AccountDetails accountDetails,
    String? panCardPath,
    String? aadhaarCardPath,
    String? photoPath,
  }) async {
    state = state.copyWith(status: EmployeeFormStatus.loading);
    try {
      final emp = await _repo.updateEmployee(
        id: id,
        name: name,
        phone: phone,
        email: email,
        gender: gender,
        joiningDate: joiningDate,
        company: company,
        currentSalary: currentSalary,
        status: status,
        accountDetails: accountDetails,
        panCardPath: panCardPath,
        aadhaarCardPath: aadhaarCardPath,
        photoPath: photoPath,
      );
      state = state.copyWith(
          status: EmployeeFormStatus.success, result: emp);
      return true;
    } on EmployeeException catch (e) {
      state = state.copyWith(
          status: EmployeeFormStatus.error,
          errorMessage: e.message,
          errorType: e.type);
      return false;
    }
  }

  void reset() => state = const EmployeeFormState();
}

final updateEmployeeProvider =
 StateNotifierProvider<UpdateEmployeeNotifier, EmployeeFormState>(
      (ref) => UpdateEmployeeNotifier(EmployeeRepository()),
);