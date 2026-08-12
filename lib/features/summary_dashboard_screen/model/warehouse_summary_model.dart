class WarehouseSummaryModel {
  final Warehouse warehouse;
  final List<Product> products;
  final StockTotals stockTotals;
  final ExhibitionActivity exhibitionActivity;
  final Transfers transfers;

  WarehouseSummaryModel({
    required this.warehouse,
    required this.products,
    required this.stockTotals,
    required this.exhibitionActivity,
    required this.transfers,
  });

  factory WarehouseSummaryModel.fromJson(Map<String, dynamic> json) {
    return WarehouseSummaryModel(
      warehouse: Warehouse.fromJson(json["warehouse"] ?? {}),
      products: (json["products"] as List? ?? [])
          .map((e) => Product.fromJson(e))
          .toList(),
      stockTotals: StockTotals.fromJson(json["stockTotals"] ?? {}),
      exhibitionActivity:
      ExhibitionActivity.fromJson(json["exhibitionActivity"] ?? {}),
      transfers: Transfers.fromJson(json["transfers"] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "warehouse": warehouse.toJson(),
      "products": products.map((e) => e.toJson()).toList(),
      "stockTotals": stockTotals.toJson(),
      "exhibitionActivity": exhibitionActivity.toJson(),
      "transfers": transfers.toJson(),
    };
  }
}

class Warehouse {
  final String id;
  final String name;
  final int warehouseNo;
  final String address;
  final String country;
  final String state;
  final String city;

  Warehouse({
    required this.id,
    required this.name,
    required this.warehouseNo,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      warehouseNo: json["warehouseNo"] ?? 0,
      address: json["address"] ?? "",
      country: json["country"] ?? "",
      state: json["state"] ?? "",
      city: json["city"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "warehouseNo": warehouseNo,
      "address": address,
      "country": country,
      "state": state,
      "city": city,
    };
  }
}

class Product {
  final String id;
  final String name;
  final String category;
  final String unit;

  final num noOfItem;
  final num repairItem;
  final num outForExhibition;
  final num lost;
  final num dead;
  final num totalNo;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.noOfItem,
    required this.repairItem,
    required this.outForExhibition,
    required this.lost,
    required this.dead,
    required this.totalNo,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      category: json["category"] ?? "",
      unit: json["unit"] ?? "",
      noOfItem: json["no_of_item"] ?? 0,
      repairItem: json["repair_item"] ?? 0,
      outForExhibition: json["out_for_exhibition"] ?? 0,
      lost: json["lost"] ?? 0,
      dead: json["dead"] ?? 0,
      totalNo: json["total_no"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "category": category,
      "unit": unit,
      "no_of_item": noOfItem,
      "repair_item": repairItem,
      "out_for_exhibition": outForExhibition,
      "lost": lost,
      "dead": dead,
      "total_no": totalNo,
    };
  }
}

class StockTotals {
  final num noOfItem;
  final num repairItem;
  final num outForExhibition;
  final num lost;
  final num dead;
  final num totalNo;

  StockTotals({
    required this.noOfItem,
    required this.repairItem,
    required this.outForExhibition,
    required this.lost,
    required this.dead,
    required this.totalNo,
  });

  factory StockTotals.fromJson(Map<String, dynamic> json) {
    return StockTotals(
      noOfItem: json["no_of_item"] ?? 0,
      repairItem: json["repair_item"] ?? 0,
      outForExhibition: json["out_for_exhibition"] ?? 0,
      lost: json["lost"] ?? 0,
      dead: json["dead"] ?? 0,
      totalNo: json["total_no"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "no_of_item": noOfItem,
      "repair_item": repairItem,
      "out_for_exhibition": outForExhibition,
      "lost": lost,
      "dead": dead,
      "total_no": totalNo,
    };
  }
}

class ExhibitionActivity {
  final List<ExhibitionData> byExhibition;
  final ExhibitionTotals totals;
  final List<OutgoingChallan> outgoingChallans;
  final List<IncomingChallan> incomingChallans;

  ExhibitionActivity({
    required this.byExhibition,
    required this.totals,
    required this.outgoingChallans,
    required this.incomingChallans,
  });

  factory ExhibitionActivity.fromJson(Map<String, dynamic> json) {
    return ExhibitionActivity(
      byExhibition: (json["byExhibition"] as List? ?? [])
          .map((e) => ExhibitionData.fromJson(e))
          .toList(),
      totals: ExhibitionTotals.fromJson(json["totals"] ?? {}),
      outgoingChallans: (json["outgoingChallans"] as List? ?? [])
          .map((e) => OutgoingChallan.fromJson(e))
          .toList(),
      incomingChallans: (json["incomingChallans"] as List? ?? [])
          .map((e) => IncomingChallan.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "byExhibition": byExhibition.map((e) => e.toJson()).toList(),
      "totals": totals.toJson(),
      "outgoingChallans":
      outgoingChallans.map((e) => e.toJson()).toList(),
      "incomingChallans":
      incomingChallans.map((e) => e.toJson()).toList(),
    };
  }
}

class ExhibitionData {
  final String exhibitionId;
  final String exhibitionName;
  final List<ExhibitionProduct> products;

  ExhibitionData({
    required this.exhibitionId,
    required this.exhibitionName,
    required this.products,
  });

  factory ExhibitionData.fromJson(Map<String, dynamic> json) {
    return ExhibitionData(
      exhibitionId: json["exhibition_id"] ?? "",
      exhibitionName: json["exhibition_name"] ?? "",
      products: (json["products"] as List? ?? [])
          .map((e) => ExhibitionProduct.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "exhibition_id": exhibitionId,
      "exhibition_name": exhibitionName,
      "products": products.map((e) => e.toJson()).toList(),
    };
  }
}

class ExhibitionProduct {
  final String productId;
  final String productName;

  final num totalSent;
  final num totalReturned;
  final num lost;
  final num dead;
  final num stillPending;

  ExhibitionProduct({
    required this.productId,
    required this.productName,
    required this.totalSent,
    required this.totalReturned,
    required this.lost,
    required this.dead,
    required this.stillPending,
  });

  factory ExhibitionProduct.fromJson(Map<String, dynamic> json) {
    return ExhibitionProduct(
      productId: json["product_id"] ?? "",
      productName: json["product_name"] ?? "",
      totalSent: json["total_sent"] ?? 0,
      totalReturned: json["total_returned"] ?? 0,
      lost: json["lost"] ?? 0,
      dead: json["dead"] ?? 0,
      stillPending: json["still_pending"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "product_id": productId,
      "product_name": productName,
      "total_sent": totalSent,
      "total_returned": totalReturned,
      "lost": lost,
      "dead": dead,
      "still_pending": stillPending,
    };
  }
}

class ExhibitionTotals {
  final num totalSent;
  final num totalReturned;
  final num totalLost;
  final num totalDead;
  final num stillPending;

  ExhibitionTotals({
    required this.totalSent,
    required this.totalReturned,
    required this.totalLost,
    required this.totalDead,
    required this.stillPending,
  });

  factory ExhibitionTotals.fromJson(Map<String, dynamic> json) {
    return ExhibitionTotals(
      totalSent: json["total_sent"] ?? 0,
      totalReturned: json["total_returned"] ?? 0,
      totalLost: json["total_lost"] ?? 0,
      totalDead: json["total_dead"] ?? 0,
      stillPending: json["still_pending"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "total_sent": totalSent,
      "total_returned": totalReturned,
      "total_lost": totalLost,
      "total_dead": totalDead,
      "still_pending": stillPending,
    };
  }
}

class OutgoingChallan {
  final String documentNumber;
  final String date;
  final String exhibitionId;
  final String exhibitionName;
  final String vehicleNo;
  final String transporterName;
  final num itemCount;
  final num totalQuantity;

  OutgoingChallan({
    required this.documentNumber,
    required this.date,
    required this.exhibitionId,
    required this.exhibitionName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
  });

  factory OutgoingChallan.fromJson(Map<String, dynamic> json) {
    return OutgoingChallan(
      documentNumber: json["document_number"] ?? "",
      date: json["date"] ?? "",
      exhibitionId: json["exhibition_id"] ?? "",
      exhibitionName: json["exhibition_name"] ?? "",
      vehicleNo: json["vehicle_no"] ?? "",
      transporterName: json["transporter_name"] ?? "",
      itemCount: json["item_count"] ?? 0,
      totalQuantity: json["total_quantity"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "document_number": documentNumber,
      "date": date,
      "exhibition_id": exhibitionId,
      "exhibition_name": exhibitionName,
      "vehicle_no": vehicleNo,
      "transporter_name": transporterName,
      "item_count": itemCount,
      "total_quantity": totalQuantity,
    };
  }
}

class IncomingChallan {
  final String documentNumber;
  final String date;
  final String exhibitionId;
  final String exhibitionName;
  final String vehicleNo;
  final String transporterName;
  final num itemCount;
  final num totalQuantity;
  final num totalLost;
  final num totalDead;

  IncomingChallan({
    required this.documentNumber,
    required this.date,
    required this.exhibitionId,
    required this.exhibitionName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
    required this.totalLost,
    required this.totalDead,
  });

  factory IncomingChallan.fromJson(Map<String, dynamic> json) {
    return IncomingChallan(
      documentNumber: json["document_number"] ?? "",
      date: json["date"] ?? "",
      exhibitionId: json["exhibition_id"] ?? "",
      exhibitionName: json["exhibition_name"] ?? "",
      vehicleNo: json["vehicle_no"] ?? "",
      transporterName: json["transporter_name"] ?? "",
      itemCount: json["item_count"] ?? 0,
      totalQuantity: json["total_quantity"] ?? 0,
      totalLost: json["total_lost"] ?? 0,
      totalDead: json["total_dead"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "document_number": documentNumber,
      "date": date,
      "exhibition_id": exhibitionId,
      "exhibition_name": exhibitionName,
      "vehicle_no": vehicleNo,
      "transporter_name": transporterName,
      "item_count": itemCount,
      "total_quantity": totalQuantity,
      "total_lost": totalLost,
      "total_dead": totalDead,
    };
  }
}


class Transfers {
  final List<TransferOut> out;
  final List<TransferIn> transferIn;
  final TransferTotals totals;

  Transfers({
    required this.out,
    required this.transferIn,
    required this.totals,
  });

  factory Transfers.fromJson(Map<String, dynamic> json) {
    return Transfers(
      out: (json["out"] as List? ?? [])
          .map((e) => TransferOut.fromJson(e))
          .toList(),
      transferIn: (json["in"] as List? ?? [])
          .map((e) => TransferIn.fromJson(e))
          .toList(),
      totals: TransferTotals.fromJson(json["totals"] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "out": out.map((e) => e.toJson()).toList(),
      "in": transferIn.map((e) => e.toJson()).toList(),
      "totals": totals.toJson(),
    };
  }
}


class TransferOut {
final String productName;
final num quantity;
final String toWarehouse;
final String date;
final String remark;

TransferOut({
required this.productName,
required this.quantity,
required this.toWarehouse,
required this.date,
required this.remark,
});

factory TransferOut.fromJson(Map<String, dynamic> json) {
return TransferOut(
productName: json["product_name"] ?? "",
quantity: json["quantity"] ?? 0,
toWarehouse: json["to_warehouse"] ?? "",
date: json["date"] ?? "",
remark: json["remark"] ?? "",
);
}

Map<String, dynamic> toJson() {
return {
"product_name": productName,
"quantity": quantity,
"to_warehouse": toWarehouse,
"date": date,
"remark": remark,
};
}
}


class TransferIn {
final String productName;
final num quantity;
final String fromWarehouse;
final String date;
final String remark;

TransferIn({
required this.productName,
required this.quantity,
required this.fromWarehouse,
required this.date,
required this.remark,
});

factory TransferIn.fromJson(Map<String, dynamic> json) {
return TransferIn(
productName: json["product_name"] ?? "",
quantity: json["quantity"] ?? 0,
fromWarehouse: json["from_warehouse"] ?? "",
date: json["date"] ?? "",
remark: json["remark"] ?? "",
);
}

Map<String, dynamic> toJson() {
return {
"product_name": productName,
"quantity": quantity,
"from_warehouse": fromWarehouse,
"date": date,
"remark": remark,
};
}
}

class TransferTotals {
final num totalTransferredOut;
final num totalTransferredIn;

TransferTotals({
required this.totalTransferredOut,
required this.totalTransferredIn,
});

factory TransferTotals.fromJson(Map<String, dynamic> json) {
return TransferTotals(
totalTransferredOut: json["total_transferred_out"] ?? 0,
totalTransferredIn: json["total_transferred_in"] ?? 0,
);
}

Map<String, dynamic> toJson() {
return {
"total_transferred_out": totalTransferredOut,
"total_transferred_in": totalTransferredIn,
};
}
}