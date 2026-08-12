import 'package:sem_group_new/network/api_client.dart';
import 'package:sem_group_new/network/api_endpoints.dart';

import 'finance_vendor_model.dart';
import 'finance_vendor_detail_model.dart';
import 'vendor_ledger_row.dart';

class FinanceVendorRepository {
  final ApiClient _api = ApiClient();

  /// ============================
  /// GET FINANCE VENDOR LIST
  /// ============================

  Future<List<FinanceVendor>> getFinanceVendors() async {
    final response = await _api.get(
      ApiEndpoints.getFinanceVendorList,
    );

    if (response == null ||
        response["success"] != true) {
      return [];
    }

    final List data =
        response["data"] ?? [];

    return data
        .map(
          (e) => FinanceVendor.fromJson(e),
    )
        .toList();
  }

  /// ============================
  /// CREATE TAXABLE ENTRY
  /// ============================

  Future<bool> createFinanceVendor({
    required String vendorId,
    required String taxableAmount,
    required String rate,
    required String date,
  }) async {
    final response = await _api.post(
      ApiEndpoints.createFinanceVendor,
      {
        "vendor": vendorId,
        "taxableAmount":
        taxableAmount,
        "rate": rate,
        "date": date,
      },requireAuth: true
    );

    return response != null &&
        response["success"] == true;
  }

  /// ============================
  /// ADD PAYMENT
  /// ============================

  Future<bool> addVendorPayment({
    required String vendorId,
    required String paidAmount,
    required String paidDate,
  }) async {
    final response = await _api.put(
      ApiEndpoints.addVendorPayment(vendorId,),
      {
        "paidAmount":
        paidAmount,
        "paidDate":
        paidDate,
      },
    );

    return response != null &&
        response["success"] == true;
  }

  /// ============================
  /// VENDOR DETAIL
  /// ============================

  Future<Map<String, dynamic>?>
  getVendorDetail(
      String vendorId) async {
    final response = await _api.get(
      ApiEndpoints
          .getFinanceVendorDetails(
        vendorId,
      ),
    );

    if (response == null ||
        response["success"] != true) {
      return null;
    }

    return response["data"];
  }

  /// ============================
  /// SUMMARY
  /// ============================

  Future<Map<String, dynamic>?>
  getVendorSummary(
      String vendorId) async {
    final data =
    await getVendorDetail(
      vendorId,
    );

    if (data == null) {
      return null;
    }

    return data["summary"];
  }

  /// ============================
  /// TAXABLE HISTORY
  /// ============================

  Future<List<TaxableHistory>>
  getTaxableHistory(
      String vendorId) async {
    final data =
    await getVendorDetail(
      vendorId,
    );

    if (data == null) {
      return [];
    }

    final List history =
        data["taxableHistory"] ?? [];

    return history
        .map(
          (e) =>
          TaxableHistory
              .fromJson(e),
    )
        .toList();
  }

  /// ============================
  /// PAYMENT HISTORY
  /// ============================

  Future<List<PaymentHistory>>
  getPaymentHistory(
      String vendorId) async {
    final data =
    await getVendorDetail(
      vendorId,
    );

    if (data == null) {
      return [];
    }

    final List history =
        data["paymentHistory"] ?? [];

    return history
        .map(
          (e) =>
          PaymentHistory
              .fromJson(e),
    )
        .toList();
  }

  /// ============================
  /// COMMON LEDGER
  /// ============================

  Future<List<VendorLedgerRow>>
  getLedgerRows(
      String vendorId) async {
    final taxable =
    await getTaxableHistory(
      vendorId,
    );

    final payments =
    await getPaymentHistory(
      vendorId,
    );

    List<VendorLedgerRow>
    rows = [];

    /// TAXABLE ENTRIES

    for (final item in taxable) {
      rows.add(
        VendorLedgerRow(
          date: item.date,
          type: "Taxable",

          taxableAmount:
          item.taxableAmount,

          rate: item.rate,

          gst: item.gst,

          paidAmount: 0,
        ),
      );
    }

    /// PAYMENT ENTRIES

    for (final item in payments) {
      rows.add(
        VendorLedgerRow(
          date: item.paidDate,
          type: "Payment",

          taxableAmount: 0,

          rate: 0,

          gst: 0,

          paidAmount:
          item.paidAmount,
        ),
      );
    }

    /// SORT BY DATE

    rows.sort(
          (a, b) =>
          a.date.compareTo(
            b.date,
          ),
    );

    return rows;
  }
}