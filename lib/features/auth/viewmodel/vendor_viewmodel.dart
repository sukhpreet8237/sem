import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/auth/repository/vendor_repository.dart';
import 'package:sem_group_new/features/vendormodule/vendor_detail_model.dart';
import 'package:sem_group_new/utils/app_toast.dart';

final vendorProvider =
    StateNotifierProvider<VendorViewModel, List<Vendor>>(
        (ref) => VendorViewModel(VendorRepository()),
    );

final vendorDetailProvider = FutureProvider.family<VendorDetail, String>(
      (ref, vendorId) async {

    return VendorRepository().getVendorDetail(vendorId);

  },
);


 class VendorViewModel extends StateNotifier<List<Vendor>> {
   final VendorRepository repo;
   List<Vendor> _all = [];

   VendorViewModel(this.repo) : super([]);

   Future<void> loadVendors() async {
     try {
       _all = await repo.getVendors();
       state = _all;
     } catch (e, s) {
       debugPrint("VENDOR ERROR: $e");
       debugPrintStack(stackTrace: s);

       AppToast.error("failed to load vendors");
     }
   }

   void search(String query) {
     if (query.isEmpty) {
       state = _all;
     }else {
       state = _all
           .where((v) =>
            v.vendorName.toLowerCase().contains(query.toLowerCase())).toList();
     }
   }

   Future<void> addVendor(Map<String,dynamic> body) async {
     await repo.addVendor(body);
     AppToast.success("Vendor added");
     loadVendors();
   }

   Future<void> updateVendor(String id, Map<String, dynamic> body) async {
     await repo.updateVendor(id, body);
     AppToast.success("Vendor updated");
     loadVendors();
   }

   Future<void> deleteVendor(String id) async {
     await repo.deleteVendor(id);
     AppToast.success("Vendor deleted");
     loadVendors();
   }

 }


