class WarehouseHistory {

  final String id;

  final String productName;

  final String unit;

  final String fromWarehouse;

  final String toWarehouse;

  final int quantity;

  final DateTime createdAt;

  WarehouseHistory({

    required this.id,

    required this.productName,

    required this.unit,

    required this.fromWarehouse,

    required this.toWarehouse,

    required this.quantity,

    required this.createdAt,

  });

  factory WarehouseHistory.fromJson(
      Map<String, dynamic> json,
      ) {

    return WarehouseHistory(

      id: json["_id"] ?? "",

      productName:
      json["product"]?["name"] ?? "Deleted Product",

      unit:
      json["product"]?["unit"] ?? "",

      fromWarehouse:
      json["fromWarehouse"]?["name"] ?? "",

      toWarehouse:
      json["toWarehouse"]?["name"] ?? "",

      quantity:
      json["quantity"] ?? 0,

      createdAt:
      DateTime.parse(json["createdAt"]).toLocal(),

    );

  }

}