class VendorLedgerRow {
  final DateTime date;

  final String type;

  final double taxableAmount;

  final double rate;

  final double gst;

  final double paidAmount;

  VendorLedgerRow({
    required this.date,
    required this.type,
    required this.taxableAmount,
    required this.rate,
    required this.gst,
    required this.paidAmount,
  });
}
