// ─── lib/features/auth/supervisor/supervisor_viewmodel.dart ───

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_repository.dart';

// ── Providers ──────────────────────────────────────────────────────────────

final supervisorRepositoryProvider =
Provider<SupervisorRepository>((ref) => SupervisorRepository());

final supervisorListProvider =
StateNotifierProvider<SupervisorNotifier, AsyncValue<List<SupervisorModel>>>(
      (ref) => SupervisorNotifier(ref),
);

// ── Create Form State ──────────────────────────────────────────────────────

class SupervisorCreateState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  const SupervisorCreateState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  SupervisorCreateState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    bool? isSuccess,
  }) {
    return SupervisorCreateState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

final supervisorCreateProvider =
StateNotifierProvider<SupervisorCreateNotifier, SupervisorCreateState>(
      (ref) => SupervisorCreateNotifier(ref),
);

// ── List Notifier ──────────────────────────────────────────────────────────

class SupervisorNotifier
    extends StateNotifier<AsyncValue<List<SupervisorModel>>> {
  final Ref ref;

  SupervisorNotifier(this.ref) : super(const AsyncLoading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final data =
      await ref.read(supervisorRepositoryProvider).getSupervisors();

      print("Supervisor Count: ${data.length}");
      print(data);



      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

// ── Create Notifier ────────────────────────────────────────────────────────

class SupervisorCreateNotifier extends StateNotifier<SupervisorCreateState> {
  final Ref ref;

  SupervisorCreateNotifier(this.ref) : super(const SupervisorCreateState());
  //
  // Future<bool> create({
  //   required String name,
  //   required String phone,
  //   required String address,
  //   required String email,
  // }) async {
  //   state = state.copyWith(isLoading: true, clearError: true);
  //   try {
  //     final success = await ref
  //         .read(supervisorRepositoryProvider)
  //         .createSupervisor(
  //       name: name,
  //       phone: phone,
  //       address: address,
  //       email: email,
  //     );
  //
  //     if (success) {
  //       // Refresh the list
  //       await ref.read(supervisorListProvider.notifier).load();
  //       state = state.copyWith(isLoading: false, isSuccess: true);
  //       return true;
  //     } else {
  //       state = state.copyWith(
  //           isLoading: false, error: "Failed to create supervisor");
  //       return false;
  //     }
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, error: e.toString());
  //     return false;
  //   }
  // }

  void reset() => state = const SupervisorCreateState();
}