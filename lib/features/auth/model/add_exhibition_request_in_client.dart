class AddExhibitionRequest {
  final String stallNo;
  final String stallName;
  final String stallSize;
  final double dealAmount;
  final double advancePayment;
  final double receivedPayment;

  const AddExhibitionRequest({
    required this.stallNo,
    required this.stallName,
    required this.stallSize,
    required this.dealAmount,
    required this.advancePayment,
    required this.receivedPayment,
  });

  Map<String, dynamic> toJson() {
    return {
      "stall_no": stallNo,
      "stall_name": stallName,
      "stall_size": stallSize,
      "deal_amount": dealAmount,
      "advance_payment": advancePayment,
      "received_payment": receivedPayment,
    };
  }
}