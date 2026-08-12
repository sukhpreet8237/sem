class TransferProductRequest {
  final String productId;
  final String fromWarehouseId;
  final String toWarehouseId;
  final int quantity;

  TransferProductRequest({
    required this.productId,
    required this.fromWarehouseId,
    required this.toWarehouseId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "fromWarehouseId": fromWarehouseId,
      "toWarehouseId": toWarehouseId,
      "quantity": quantity,
    };
  }
}