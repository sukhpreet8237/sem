// ─── lib/features/auth/transportdocuments/transaction_form_provider.dart ───

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/features/auth/transactions/transaction-modal.dart';
import 'package:sem_group_new/features/auth/transactions/transaction_repository.dart';
import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';

// ── State ──────────────────────────────────────────────────────────────────

class TransactionFormState {
  final Exhibition? exhibition;
  final String category;
  final Labour? labour;
  final TransporterModel? transporter;
  final SupervisorModel? supervisor;
  final List<PurposeEntry> purposes;
  final String paymentMode;
  final String remark;
  final DateTime transactionDate;
  final String? vehicleNumber;
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  final Vendor? vendor;

  // Selected stall object
  final LabourStall? stall;

  const TransactionFormState({
    this.exhibition,
    this.category = 'labour',
    this.labour,
    this.transporter,
    this.supervisor,
    this.purposes = const [],
    this.paymentMode = 'cash',
    this.remark = '',
    required this.transactionDate,
    this.vehicleNumber,
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.vendor,
    this.stall,
  });
  TransactionFormState copyWith({
    Exhibition? exhibition,
    String? category,

    Labour? labour,
    bool clearLabour = false,

    LabourStall? stall,
    bool clearStall = false,

    TransporterModel? transporter,
    bool clearTransporter = false,

    SupervisorModel? supervisor,
    bool clearSupervisor = false,

    List<PurposeEntry>? purposes,
    String? paymentMode,
    String? remark,
    DateTime? transactionDate,

    String? vehicleNumber,
    bool clearVehicle = false,

    bool? isLoading,
    String? error,
    bool clearError = false,
    bool? isSuccess,

    Vendor? vendor,
    bool clearVendor = false,
  }) {
    return TransactionFormState(
      exhibition: exhibition ?? this.exhibition,
      category: category ?? this.category,

      labour: clearLabour
          ? null
          : (labour ?? this.labour),

      stall: clearStall
          ? null
          : (stall ?? this.stall),

      transporter: clearTransporter
          ? null
          : (transporter ?? this.transporter),

      supervisor: clearSupervisor
          ? null
          : (supervisor ?? this.supervisor),

      purposes: purposes ?? this.purposes,
      paymentMode: paymentMode ?? this.paymentMode,
      remark: remark ?? this.remark,
      transactionDate: transactionDate ?? this.transactionDate,

      vehicleNumber: clearVehicle
          ? null
          : (vehicleNumber ?? this.vehicleNumber),

      isLoading: isLoading ?? this.isLoading,

      error: clearError
          ? null
          : (error ?? this.error),

      isSuccess: isSuccess ?? this.isSuccess,

      vendor: clearVendor
          ? null
          : (vendor ?? this.vendor),
    );
  }

  double get totalAmount => purposes.fold(0, (sum, e) => sum + e.amount);

  // bool get canSubmit {
  //   if (exhibition == null) return false;
  //   if (purposes.isEmpty) return false;
  //   if (category == 'labour' && labour == null) return false;
  //   if (category == 'transporter' && transporter == null) return false;  // ✅ was 'transport'
  //   if (category == 'supervisor' && supervisor == null) return false;
  //   return true;
  // }


  bool get canSubmit {
    if (exhibition == null) return false;

    if (purposes.isEmpty) return false;

    if (remark.trim().isEmpty) return false;

    // Labour is required, but stall is OPTIONAL
    if (category == 'labour' && labour == null) {
      return false;
    }

    // if (category == 'labour') {
    //   if (labour == null) return false;
    //   if (stall == null) return false;
    // }

    if (category == 'transporter' && transporter == null) return false;

    if (category == 'supervisor' && supervisor == null) return false;

    if (category == "vendor" && vendor == null) {
      return false;
    }

    return true;
  }
}

// ── Notifier ───────────────────────────────────────────────────────────────

class TransactionFormNotifier extends StateNotifier<TransactionFormState> {
  TransactionFormNotifier(this.ref)
      : super(TransactionFormState(transactionDate: DateTime.now()));

  final Ref ref;
  final _repo = TransactionRepository();

  // ✅ Changing exhibition resets everything below it
  void setExhibition(Exhibition e) => state = state.copyWith(
    exhibition: e,
    category: 'labour',
    clearLabour: true,
    clearTransporter: true,
    clearStall: true, // ADD
    clearSupervisor: true,
    purposes: [],
    clearVehicle: true,
    clearError: true,
  );

  // ✅ Changing category resets person, vehicle, purposes
  void setCategory(String c) => state = state.copyWith(
    category: c,
    clearLabour: true,
    clearTransporter: true,
    clearSupervisor: true,
    clearStall: true, // ADD
    purposes: [],
    clearVehicle: true,
    clearError: true,
    clearVendor: true,
  );

  void setStall(LabourStall stall) {
    state = state.copyWith(stall: stall);
  }

  void setLabour(Labour l) {
    state = state.copyWith(
      labour: l,
      clearStall: true,
      clearError: true,
    );
  }

  void setTransporter(TransporterModel t) =>
      state = state.copyWith(transporter: t, clearError: true);

  void setSupervisor(SupervisorModel s) =>
      state = state.copyWith(supervisor: s, clearError: true);

  void addPurpose(PurposeEntry p) =>
      state = state.copyWith(purposes: [...state.purposes, p]);

  void removePurpose(int index) {
    final list = [...state.purposes];
    list.removeAt(index);
    state = state.copyWith(purposes: list);
  }

  void setVendor(Vendor vendor) {
    state = state.copyWith(
      vendor: vendor,
      clearError: true,
    );
  }

  void setPaymentMode(String m) => state = state.copyWith(paymentMode: m);

  void setRemark(String r) => state = state.copyWith(remark: r);

  void setDate(DateTime d) => state = state.copyWith(transactionDate: d);

  void setVehicleNumber(String v) =>
      state = state.copyWith(vehicleNumber: v);

 // Future<bool> submit(String loggedInUserId) async {



  Future<Map<String, dynamic>?> submit(String loggedInUserId) async {
    if (!state.canSubmit) return null;

    state = state.copyWith(
      isLoading: true,
      clearError: true,
    );

    try {
      final model = TransactionModel(
        exhibition: state.exhibition!.id,
        paymentBy: loggedInUserId,
        category: state.category,
        labourId: state.labour?.id,
        labourName: state.labour?.name,
        transporterId: state.transporter?.id,
        transporterName: state.transporter?.name,
        supervisorId: state.supervisor?.id,
        supervisorName: state.supervisor?.fullName,
        vendorId: state.vendor?.id,
        vendorName: state.vendor?.vendorName,
        purposes: state.purposes,
        paymentMode: state.paymentMode,
        remark: state.remark,
        transactionDate: state.transactionDate.toIso8601String(),
        vehicleNumber: state.category == "transporter" ? state.vehicleNumber : null,
        stallId: state.category == "labour" ? state.stall?.id : null,
      );

      final response = await _repo.createTransaction(model);

      /// API FAILED
      if (response["success"] != true) {
        state = state.copyWith(
          isLoading: false,
          error: response["message"] ?? "Transaction failed",
        );

        return null;
      }

      debugPrint("Logged In User Id = $loggedInUserId");

      final paymentByName =
      await _repo.getUserNameById(loggedInUserId);

      String paymentTo = "";

      switch (state.category) {
        case "labour":
          paymentTo = state.labour?.name ?? "";
          break;

        case "supervisor":
          paymentTo = state.supervisor?.fullName ?? "";
          break;

        case "transporter":
          paymentTo = state.transporter?.name ?? "";
          break;

        case "vendor":
          paymentTo = state.vendor?.vendorName ?? "";
          break;
      }

      response["payment_to"] = paymentTo;
      response["payment_by"] = paymentByName;

      ref.invalidate(labourListProvider);
      ref.invalidate(supervisorListProvider);
      ref.invalidate(transporterListProvider);
      ref.invalidate(vendorProvider);

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
        clearError: true,
      );

      return response;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );

      return null;
    }
  }





 //   Future<Map<String, dynamic>?> submit(
 //      String loggedInUserId,
 //      ) async {
 //     if (!state.canSubmit)
 //       return null;
 //    // if (!state.canSubmit) return false;
 //    state = state.copyWith(isLoading: true, clearError: true);
 //    try {
 //      final model = TransactionModel(
 //        exhibition: state.exhibition!.id,
 //        paymentBy: loggedInUserId,
 //        category: state.category,
 //        labourId: state.labour?.id,
 //        labourName: state.labour?.name,
 //        transporterId: state.transporter?.id,
 //        transporterName: state.transporter?.name,
 //        supervisorId: state.supervisor?.id,
 //        supervisorName: state.supervisor?.fullName,
 //        vendorId: state.vendor?.id,
 //        vendorName: state.vendor?.vendorName,
 //        purposes: state.purposes,
 //        paymentMode: state.paymentMode,
 //        remark: state.remark,
 //        transactionDate: state.transactionDate.toIso8601String(),
 //        vehicleNumber: state.category == 'transporter' ? state.vehicleNumber : null,
 //      );
 //   //   await _repo.createTransaction(model);
 //
 // //     final response = await _repo.createTransaction(model);
 //
 //
 //      final response = await _repo.createTransaction(model);
 //
 //
 //      if (response["success"] != true) {
 //        state = state.copyWith(
 //          isLoading: false,
 //          error: response["message"] ?? "Transaction failed",
 //        );
 //
 //        return null;
 //      }
 //
 //      debugPrint(
 //        "Logged In User Id = $loggedInUserId",
 //      );
 //      final paymentByName =
 //      await _repo.getUserNameById(
 //        loggedInUserId,
 //      );
 //
 //      String paymentTo = "";
 //
 //      if (state.category == "labour") {
 //        paymentTo = state.labour?.name ?? "";
 //      }
 //
 //      if (state.category == "supervisor") {
 //        paymentTo = state.supervisor?.fullName ?? "";
 //      }
 //
 //      if (state.category == "transporter") {
 //        paymentTo = state.transporter?.name ?? "";
 //      }
 //
 //      if (state.category == "vendor") {
 //        paymentTo = state.vendor?.vendorName ?? "";
 //      }
 //
 //      response["payment_to"] = paymentTo;
 //
 //   //   response["payment_by"] = loggedInUserId;
 //      response["payment_by"] = paymentByName;
 //
 //      ref.invalidate(labourListProvider);
 //      ref.invalidate(supervisorListProvider);
 //      ref.invalidate(transporterListProvider);
 //      ref.invalidate(vendorProvider);
 //      state = state.copyWith(isLoading: false, isSuccess: true);
 //      //eturn true;
 //      return response;
 //
 //    } catch (e) {
 //      state = state.copyWith(isLoading: false, error: e.toString());
 //     // return false;
 //       return null;
 //    }
 //  }

  void reset() =>
      state = TransactionFormState(transactionDate: DateTime.now());
}

// ── Provider ───────────────────────────────────────────────────────────────

final transactionFormProvider = StateNotifierProvider.autoDispose<TransactionFormNotifier,
    TransactionFormState>(
      (ref) => TransactionFormNotifier(ref),
);


// final transactionFormProvider =
// StateNotifierProvider<TransactionFormNotifier, TransactionFormState>(
//       (ref) => TransactionFormNotifier(ref),
// );

