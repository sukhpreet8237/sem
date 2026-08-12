class ExhibitionSummaryModel {
  final ExhibitionInfo exhibition;
  final Overall overall;
  final WarehouseProducts warehouseProducts;
  final Labour labour;
  final Transporter transporter;
  final Supervisor supervisor;
  final Vendor vendor;
  final ClientSummary client;



  ExhibitionSummaryModel({
    required this.exhibition,
    required this.overall,
    required this.warehouseProducts,
    required this.labour,
    required this.transporter,
    required this.supervisor,
    required this.vendor,
    required this.client,


  });

  factory ExhibitionSummaryModel.fromJson(Map<String, dynamic> json) {
    return ExhibitionSummaryModel(
      exhibition: ExhibitionInfo.fromJson(json['exhibition'] ?? {}),
      overall: Overall.fromJson(json['overall'] ?? {}),
      warehouseProducts: WarehouseProducts.fromJson(json['warehouseProducts'] ?? {}),
      labour: Labour.fromJson(json['labour'] ?? {}),
      transporter: Transporter.fromJson(json['transporter'] ?? {}),
      supervisor: Supervisor.fromJson(json['supervisor'] ?? {}),
      vendor: Vendor.fromJson(json['vendor'] ?? {}),
      client: ClientSummary.fromJson(json['client'] ?? {}),

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exhibition': exhibition.toJson(),
      'overall': overall.toJson(),
      'warehouseProducts': warehouseProducts.toJson(),
      'labour': labour.toJson(),
      'transporter': transporter.toJson(),
      'supervisor': supervisor.toJson(),
      'client': client.toJson(),
      'vendor': vendor.toJson(),


    };
  }
}

class ExhibitionInfo {
  final String id;
  final String name;
  final String venue;
  final String organiser;
  final String country;
  final String state;
  final String city;
  final String? startDate;
  final String? endDate;

  ExhibitionInfo({
    required this.id,
    required this.name,
    required this.venue,
    required this.organiser,
    required this.country,
    required this.state,
    required this.city,
    this.startDate,
    this.endDate,
  });

  factory ExhibitionInfo.fromJson(Map<String, dynamic> json) {
    return ExhibitionInfo(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      venue: json['venue'] ?? '',
      organiser: json['organiser'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      startDate: json['startDate'],
      endDate: json['endDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'venue': venue,
      'organiser': organiser,
      'country': country,
      'state': state,
      'city': city,
      'startDate': startDate,
      'endDate': endDate,
    };
  }
}

class WarehouseProducts {
  final List<WarehouseData> byWarehouse;
  final WarehouseTotals totals;
  final List<OutgoingChallan> outgoingChallans;
  final List<IncomingChallan> incomingChallans;

  WarehouseProducts({
    required this.byWarehouse,
    required this.totals,
    required this.outgoingChallans,
    required this.incomingChallans,
  });

  factory WarehouseProducts.fromJson(Map<String, dynamic> json) {
    return WarehouseProducts(
      byWarehouse: (json['byWarehouse'] as List? ?? [])
          .map((e) => WarehouseData.fromJson(e))
          .toList(),
      totals: WarehouseTotals.fromJson(json['totals'] ?? {}),
      outgoingChallans: (json['outgoingChallans'] as List? ?? [])
          .map((e) => OutgoingChallan.fromJson(e))
          .toList(),
      incomingChallans: (json['incomingChallans'] as List? ?? [])
          .map((e) => IncomingChallan.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'byWarehouse': byWarehouse.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
      'outgoingChallans':
      outgoingChallans.map((e) => e.toJson()).toList(),
      'incomingChallans':
      incomingChallans.map((e) => e.toJson()).toList(),
    };
  }
}

class WarehouseData {
  final String warehouseId;
  final String warehouseName;
  final List<ProductSummary> products;

  WarehouseData({
    required this.warehouseId,
    required this.warehouseName,
    required this.products,
  });

  factory WarehouseData.fromJson(Map<String, dynamic> json) {
    return WarehouseData(
      warehouseId: json['warehouse_id'] ?? '',
      warehouseName: json['warehouse_name'] ?? '',
      products: (json['products'] as List? ?? [])
          .map((e) => ProductSummary.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'warehouse_id': warehouseId,
      'warehouse_name': warehouseName,
      'products': products.map((e) => e.toJson()).toList(),
    };
  }
}

class ProductSummary {
  final String productId;
  final String productName;
  final num totalSent;
  final num totalReturned;
  final num lost;
  final num dead;
  final num stillPending;

  ProductSummary({
    required this.productId,
    required this.productName,
    required this.totalSent,
    required this.totalReturned,
    required this.lost,
    required this.dead,
    required this.stillPending,
  });

  factory ProductSummary.fromJson(Map<String, dynamic> json) {
    return ProductSummary(
      productId: json['product_id'] ?? '',
      productName: json['product_name'] ?? '',
      totalSent: json['total_sent'] ?? 0,
      totalReturned: json['total_returned'] ?? 0,
      lost: json['lost'] ?? 0,
      dead: json['dead'] ?? 0,
      stillPending: json['still_pending'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'product_name': productName,
      'total_sent': totalSent,
      'total_returned': totalReturned,
      'lost': lost,
      'dead': dead,
      'still_pending': stillPending,
    };
  }
}

class WarehouseTotals {
  final num totalSent;
  final num totalReturned;
  final num totalLost;
  final num totalDead;
  final num stillPending;

  WarehouseTotals({
    required this.totalSent,
    required this.totalReturned,
    required this.totalLost,
    required this.totalDead,
    required this.stillPending,
  });

  factory WarehouseTotals.fromJson(Map<String, dynamic> json) {
    return WarehouseTotals(
      totalSent: json['total_sent'] ?? 0,
      totalReturned: json['total_returned'] ?? 0,
      totalLost: json['total_lost'] ?? 0,
      totalDead: json['total_dead'] ?? 0,
      stillPending: json['still_pending'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_sent': totalSent,
      'total_returned': totalReturned,
      'total_lost': totalLost,
      'total_dead': totalDead,
      'still_pending': stillPending,
    };
  }
}

class OutgoingChallan {
  final String documentNumber;
  final String date;
  final String warehouseName;
  final String vehicleNo;
  final String transporterName;
  final num itemCount;
  final num totalQuantity;

  OutgoingChallan({
    required this.documentNumber,
    required this.date,
    required this.warehouseName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
  });

  factory OutgoingChallan.fromJson(Map<String, dynamic> json) {
    return OutgoingChallan(
      documentNumber: json['document_number'] ?? '',
      date: json['date'] ?? '',
      warehouseName: json['warehouse_name'] ?? '',
      vehicleNo: json['vehicle_no'] ?? '',
      transporterName: json['transporter_name'] ?? '',
      itemCount: json['item_count'] ?? 0,
      totalQuantity: json['total_quantity'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'document_number': documentNumber,
      'date': date,
      'warehouse_name': warehouseName,
      'vehicle_no': vehicleNo,
      'transporter_name': transporterName,
      'item_count': itemCount,
      'total_quantity': totalQuantity,
    };
  }
}

class IncomingChallan {
  final String documentNumber;
  final String date;
  final String warehouseName;
  final String vehicleNo;
  final String transporterName;
  final num itemCount;
  final num totalQuantity;
  final num totalLost;
  final num totalDead;

  IncomingChallan({
    required this.documentNumber,
    required this.date,
    required this.warehouseName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
    required this.totalLost,
    required this.totalDead,
  });

  factory IncomingChallan.fromJson(Map<String, dynamic> json) {
    return IncomingChallan(
      documentNumber: json['document_number'] ?? '',
      date: json['date'] ?? '',
      warehouseName: json['warehouse_name'] ?? '',
      vehicleNo: json['vehicle_no'] ?? '',
      transporterName: json['transporter_name'] ?? '',
      itemCount: json['item_count'] ?? 0,
      totalQuantity: json['total_quantity'] ?? 0,
      totalLost: json['total_lost'] ?? 0,
      totalDead: json['total_dead'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'document_number': documentNumber,
      'date': date,
      'warehouse_name': warehouseName,
      'vehicle_no': vehicleNo,
      'transporter_name': transporterName,
      'item_count': itemCount,
      'total_quantity': totalQuantity,
      'total_lost': totalLost,
      'total_dead': totalDead,
    };
  }
}

class Labour {
  final List<LabourPerson> people;
  final LabourTotals totals;

  Labour({
    required this.people,
    required this.totals,
  });

  factory Labour.fromJson(Map<String, dynamic> json) {
    return Labour(
      people: (json['people'] as List? ?? [])
          .map((e) => LabourPerson.fromJson(e))
          .toList(),
      totals: LabourTotals.fromJson(json['totals'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'people': people.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}

// class LabourPerson {
//   final String id;
//   final String name;
//   final num dealAmount;
//   final num recordedAmount;
//   final num pendingAmount;
//   final List<LabourPurpose> purposes;

class LabourPerson {
  final String id;
  final String name;

  final num expenseAmount;
  final List<ExpensePurpose> expensePurposes;

  final num dealAmount;
  final num pendingAmount;

  final List<LabourPurpose> purposes;


  LabourPerson({
    required this.id,
    required this.name,
    required this.expenseAmount,
    required this.expensePurposes,
    required this.dealAmount,
    required this.pendingAmount,
    required this.purposes,
  });


  // LabourPerson({
  //   required this.id,
  //   required this.name,
  //   required this.dealAmount,
  //   required this.recordedAmount,
  //   required this.pendingAmount,
  //   required this.purposes,
  // });

  factory LabourPerson.fromJson(Map<String, dynamic> json) {
    return LabourPerson(
      id: json['id'] ?? '',
      name: json['name'] ?? '',

      expenseAmount: json['expense_amount'] ?? 0,

      expensePurposes: (json['expense_purposes'] as List? ?? [])
          .map((e) => ExpensePurpose.fromJson(e))
          .toList(),

      dealAmount: json['deal_amount'] ?? 0,

      pendingAmount: json['pending_amount'] ?? 0,

      purposes: (json['purposes'] as List? ?? [])
          .map((e) => LabourPurpose.fromJson(e))
          .toList(),

      // dealAmount: json['deal_amount'] ?? 0,
      // recordedAmount: json['recorded_amount'] ?? 0,
      // pendingAmount: json['pending_amount'] ?? 0,
      // purposes: (json['purposes'] as List? ?? [])
      //     .map((e) => LabourPurpose.fromJson(e))
      //     .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'deal_amount': dealAmount,
    //  'recorded_amount': recordedAmount,
      'expense_amount': expenseAmount,

      'expense_purposes': expensePurposes.map((e) => e.toJson()).toList(),

      'pending_amount': pendingAmount,
      'purposes': purposes.map((e) => e.toJson()).toList(),
    };
  }
}


class ExpensePurpose {
  final String purpose;
  final num amount;

  ExpensePurpose({
    required this.purpose,
    required this.amount,
  });

  factory ExpensePurpose.fromJson(Map<String, dynamic> json) {
    return ExpensePurpose(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}

class LabourPurpose {
  final String purpose;
  final num amount;

  LabourPurpose({
    required this.purpose,
    required this.amount,
  });

  factory LabourPurpose.fromJson(Map<String, dynamic> json) {
    return LabourPurpose(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}


class LabourTotals {
  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  LabourTotals({
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
  });

  factory LabourTotals.fromJson(Map<String, dynamic> json) {
    return LabourTotals(
      expenseAmount: json['expense_amount'] ?? 0,
      dealAmount: json['deal_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expense_amount': expenseAmount,
      'deal_amount': dealAmount,
      'pending_amount': pendingAmount,
    };
  }
}

// class LabourTotals {
//   final num dealAmount;
//   final num recordedAmount;
//   final num pendingAmount;
//
//   LabourTotals({
//     required this.dealAmount,
//     required this.recordedAmount,
//     required this.pendingAmount,
//   });
//
//   factory LabourTotals.fromJson(Map<String, dynamic> json) {
//     return LabourTotals(
//       dealAmount: json['deal_amount'] ?? 0,
//       recordedAmount: json['recorded_amount'] ?? 0,
//       pendingAmount: json['pending_amount'] ?? 0,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'deal_amount': dealAmount,
//       'recorded_amount': recordedAmount,
//       'pending_amount': pendingAmount,
//     };
//   }
// }

class Transporter {
  final List<TransporterPerson> people;
  final TransporterTotals totals;

  Transporter({
    required this.people,
    required this.totals,
  });

  factory Transporter.fromJson(Map<String, dynamic> json) {
    return Transporter(
      people: (json['people'] as List? ?? [])
          .map((e) => TransporterPerson.fromJson(e))
          .toList(),
      totals: TransporterTotals.fromJson(json['totals'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'people': people.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}

class TransporterPerson {
  final String id;
  final String name;
  final num expenseAmount;
  final List<ExpensePurpose> expensePurposes;

  final num dealAmount;
  final num pendingAmount;

  final List<TransporterPurpose> purposes;


  // final num dealAmount;
  // final num recordedAmount;
  // final num pendingAmount;
  // final List<TransporterPurpose> purposes;

  TransporterPerson({
    required this.id,
    required this.name,
    required this.expenseAmount,
    required this.expensePurposes,
    required this.dealAmount,
    required this.pendingAmount,
    required this.purposes,
  });


  // TransporterPerson({
  //   required this.id,
  //   required this.name,
  //   required this.dealAmount,
  //   required this.recordedAmount,
  //   required this.pendingAmount,
  //   required this.purposes,
  // });

  factory TransporterPerson.fromJson(Map<String, dynamic> json) {
    return TransporterPerson(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      expenseAmount: json['expense_amount'] ?? 0,

      expensePurposes: (json['expense_purposes'] as List? ?? [])
          .map((e) => ExpensePurpose.fromJson(e))
          .toList(),

      dealAmount: json['deal_amount'] ?? 0,

      pendingAmount: json['pending_amount'] ?? 0,

      purposes: (json['purposes'] as List? ?? [])
          .map((e) => TransporterPurpose.fromJson(e))
          .toList(),

      // dealAmount: json['deal_amount'] ?? 0,
      // recordedAmount: json['recorded_amount'] ?? 0,
      // pendingAmount: json['pending_amount'] ?? 0,
      // purposes: (json['purposes'] as List? ?? [])
      //     .map((e) => TransporterPurpose.fromJson(e))
      //     .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'deal_amount': dealAmount,
      //'recorded_amount': recordedAmount,
      'expense_amount': expenseAmount,

      'expense_purposes':
      expensePurposes.map((e) => e.toJson()).toList(),
      'pending_amount': pendingAmount,
      'purposes': purposes.map((e) => e.toJson()).toList(),
    };
  }
}

class TransporterPurpose {
  final String purpose;
  final num amount;

  TransporterPurpose({
    required this.purpose,
    required this.amount,
  });

  factory TransporterPurpose.fromJson(Map<String, dynamic> json) {
    return TransporterPurpose(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}

class TransporterTotals {
  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  TransporterTotals({
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
  });

  factory TransporterTotals.fromJson(Map<String, dynamic> json) {
    return TransporterTotals(
      expenseAmount: json['expense_amount'] ?? 0,
      dealAmount: json['deal_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expense_amount': expenseAmount,
      'deal_amount': dealAmount,
      'pending_amount': pendingAmount,
    };
  }
}

// class TransporterTotals {
//   final num dealAmount;
//   final num recordedAmount;
//   final num pendingAmount;
//
//   TransporterTotals({
//     required this.dealAmount,
//     required this.recordedAmount,
//     required this.pendingAmount,
//   });
//
//   factory TransporterTotals.fromJson(Map<String, dynamic> json) {
//     return TransporterTotals(
//       dealAmount: json['deal_amount'] ?? 0,
//       recordedAmount: json['recorded_amount'] ?? 0,
//       pendingAmount: json['pending_amount'] ?? 0,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'deal_amount': dealAmount,
//       'recorded_amount': recordedAmount,
//       'pending_amount': pendingAmount,
//     };
//   }
// }

class Supervisor {
  final List<SupervisorPerson> people;
  final SupervisorTotals totals;

  Supervisor({
    required this.people,
    required this.totals,
  });

  factory Supervisor.fromJson(Map<String, dynamic> json) {
    return Supervisor(
      people: (json['people'] as List? ?? [])
          .map((e) => SupervisorPerson.fromJson(e))
          .toList(),
      totals: SupervisorTotals.fromJson(json['totals'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'people': people.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}

class SupervisorPerson {
  final String id;
  final String name;
  final num expenseAmount;
  final List<ExpensePurpose> expensePurposes;

  final num dealAmount;
  final num pendingAmount;

  final List<SupervisorPurpose> purposes;

  // final num dealAmount;
  // final num recordedAmount;
  // final num pendingAmount;
  // final List<SupervisorPurpose> purposes;

  SupervisorPerson({
    required this.id,
    required this.name,
    required this.expenseAmount,
    required this.expensePurposes,
    required this.dealAmount,
    required this.pendingAmount,
    required this.purposes,
  });


  // SupervisorPerson({
  //   required this.id,
  //   required this.name,
  //   required this.dealAmount,
  //   required this.recordedAmount,
  //   required this.pendingAmount,
  //   required this.purposes,
  // });

  factory SupervisorPerson.fromJson(Map<String, dynamic> json) {
    return SupervisorPerson(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      expenseAmount: json['expense_amount'] ?? 0,

      expensePurposes: (json['expense_purposes'] as List? ?? [])
          .map((e) => ExpensePurpose.fromJson(e))
          .toList(),

      dealAmount: json['deal_amount'] ?? 0,

      pendingAmount: json['pending_amount'] ?? 0,

      purposes: (json['purposes'] as List? ?? [])
          .map((e) => SupervisorPurpose.fromJson(e))
          .toList(),

      // dealAmount: json['deal_amount'] ?? 0,
      // recordedAmount: json['recorded_amount'] ?? 0,
      // pendingAmount: json['pending_amount'] ?? 0,
      // purposes: (json['purposes'] as List? ?? [])
      //     .map((e) => SupervisorPurpose.fromJson(e))
      //     .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'deal_amount': dealAmount,
      //'recorded_amount': recordedAmount,
      'expense_amount': expenseAmount,

      'expense_purposes': expensePurposes.map((e) => e.toJson()).toList(),
      'pending_amount': pendingAmount,
      'purposes': purposes.map((e) => e.toJson()).toList(),
    };
  }
}

class SupervisorPurpose {
  final String purpose;
  final num amount;

  SupervisorPurpose({
    required this.purpose,
    required this.amount,
  });

  factory SupervisorPurpose.fromJson(Map<String, dynamic> json) {
    return SupervisorPurpose(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}

class SupervisorTotals {
  final num expenseAmount;
  final num dealAmount;
  final num pendingAmount;

  SupervisorTotals({
    required this.expenseAmount,
    required this.dealAmount,
    required this.pendingAmount,
  });

  factory SupervisorTotals.fromJson(Map<String, dynamic> json) {
    return SupervisorTotals(
      expenseAmount: json['expense_amount'] ?? 0,
      dealAmount: json['deal_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'expense_amount': expenseAmount,
      'deal_amount': dealAmount,
      'pending_amount': pendingAmount,
    };
  }
}

class Vendor {
  final List<VendorPerson> people;
  final VendorTotals totals;

  Vendor({
    required this.people,
    required this.totals,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      people: (json['people'] as List? ?? [])
          .map((e) => VendorPerson.fromJson(e))
          .toList(),
      totals: VendorTotals.fromJson(json['totals'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'people': people.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}

class VendorPerson {
  final String id;
  final String name;

  final num totalAmount;
  final num paidAmount;
  final num pendingAmount;

  final List<VendorPurpose> purposes;

  VendorPerson({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.paidAmount,
    required this.pendingAmount,
    required this.purposes,
  });

  factory VendorPerson.fromJson(Map<String, dynamic> json) {
    return VendorPerson(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      totalAmount: json['total_amount'] ?? 0,
      paidAmount: json['paid_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
      purposes: (json['purposes'] as List? ?? [])
          .map((e) => VendorPurpose.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'total_amount': totalAmount,
      'paid_amount': paidAmount,
      'pending_amount': pendingAmount,
      'purposes': purposes.map((e) => e.toJson()).toList(),
    };
  }
}

class VendorPurpose {
  final String purpose;
  final num amount;

  VendorPurpose({
    required this.purpose,
    required this.amount,
  });

  factory VendorPurpose.fromJson(Map<String, dynamic> json) {
    return VendorPurpose(
      purpose: json['purpose'] ?? '',
      amount: json['amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'amount': amount,
    };
  }
}

class VendorTotals {
  final num totalAmount;
  final num paidAmount;
  final num pendingAmount;

  VendorTotals({
    required this.totalAmount,
    required this.paidAmount,
    required this.pendingAmount,
  });

  factory VendorTotals.fromJson(Map<String, dynamic> json) {
    return VendorTotals(
      totalAmount: json['total_amount'] ?? 0,
      paidAmount: json['paid_amount'] ?? 0,
      pendingAmount: json['pending_amount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_amount': totalAmount,
      'paid_amount': paidAmount,
      'pending_amount': pendingAmount,
    };
  }
}

class ClientSummary {
  final List<ClientData> clients;
  final ClientTotals totals;

  ClientSummary({
    required this.clients,
    required this.totals,
  });

  factory ClientSummary.fromJson(Map<String, dynamic> json) {
    return ClientSummary(
      clients: (json['clients'] as List? ?? [])
          .map((e) => ClientData.fromJson(e))
          .toList(),
      totals: ClientTotals.fromJson(json['totals'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'clients': clients.map((e) => e.toJson()).toList(),
      'totals': totals.toJson(),
    };
  }
}

class ClientData {
  final String clientId;
  final String name;
  final String company;
  final String phone;
  final List<ClientStall> stalls;
  final num totalDealAmount;
  final num totalPaid;
  final num totalRemaining;

  ClientData({
    required this.clientId,
    required this.name,
    required this.company,
    required this.phone,
    required this.stalls,
    required this.totalDealAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory ClientData.fromJson(Map<String, dynamic> json) {
    return ClientData(
      clientId: json['client_id'] ?? '',
      name: json['name'] ?? '',
      company: json['company'] ?? '',
      phone: json['phone'] ?? '',
      stalls: (json['stalls'] as List? ?? [])
          .map((e) => ClientStall.fromJson(e))
          .toList(),
      totalDealAmount: json['total_deal_amount'] ?? 0,
      totalPaid: json['total_paid'] ?? 0,
      totalRemaining: json['total_remaining'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'client_id': clientId,
      'name': name,
      'company': company,
      'phone': phone,
      'stalls': stalls.map((e) => e.toJson()).toList(),
      'total_deal_amount': totalDealAmount,
      'total_paid': totalPaid,
      'total_remaining': totalRemaining,
    };
  }
}

class ClientStall {
  final String stallNo;
  final String stallName;
  final String stallSize;
  final num dealAmount;
  final num advancePayment;
  final num receivedPayment;
  final num totalPaid;
  final num remainingPayment;

  ClientStall({
    required this.stallNo,
    required this.stallName,
    required this.stallSize,
    required this.dealAmount,
    required this.advancePayment,
    required this.receivedPayment,
    required this.totalPaid,
    required this.remainingPayment,
  });

  factory ClientStall.fromJson(Map<String, dynamic> json) {
    return ClientStall(
      stallNo: json['stall_no'] ?? '',
      stallName: json['stall_name'] ?? '',
      stallSize: json['stall_size'] ?? '',
      dealAmount: json['deal_amount'] ?? 0,
      advancePayment: json['advance_payment'] ?? 0,
      receivedPayment: json['received_payment'] ?? 0,
      totalPaid: json['total_paid'] ?? 0,
      remainingPayment: json['remaining_payment'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stall_no': stallNo,
      'stall_name': stallName,
      'stall_size': stallSize,
      'deal_amount': dealAmount,
      'advance_payment': advancePayment,
      'received_payment': receivedPayment,
      'total_paid': totalPaid,
      'remaining_payment': remainingPayment,
    };
  }
}

class ClientTotals {
  final num totalDealAmount;
  final num totalPaid;
  final num totalRemaining;

  ClientTotals({
    required this.totalDealAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory ClientTotals.fromJson(Map<String, dynamic> json) {
    return ClientTotals(
      totalDealAmount: json['total_deal_amount'] ?? 0,
      totalPaid: json['total_paid'] ?? 0,
      totalRemaining: json['total_remaining'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_deal_amount': totalDealAmount,
      'total_paid': totalPaid,
      'total_remaining': totalRemaining,
    };
  }
}

class Overall {
  final num revenueBilled;
  final num revenueCollected;

  final num expenseAgreed;
  final num expenseRecorded;

  final VendorExpense vendorExpense;

  final num profitProjected;
  final num profitActual;

  final ProductLossUnits productLossUnits;

  final List<String> notes;

  Overall({
    required this.revenueBilled,
    required this.revenueCollected,
    required this.expenseAgreed,
    required this.expenseRecorded,
    required this.vendorExpense,
    required this.profitProjected,
    required this.profitActual,
    required this.productLossUnits,
    required this.notes,
  });

  factory Overall.fromJson(Map<String, dynamic> json) {
    return Overall(
      revenueBilled: json["revenue_billed"] ?? 0,
      revenueCollected: json["revenue_collected"] ?? 0,
      expenseAgreed: json["expense_agreed"] ?? 0,
      expenseRecorded: json["expense_recorded"] ?? 0,
      vendorExpense:
      VendorExpense.fromJson(json["vendor_expense"] ?? {}),
      profitProjected: json["profit_projected"] ?? 0,
      profitActual: json["profit_actual"] ?? 0,
      productLossUnits:
      ProductLossUnits.fromJson(json["product_loss_units"] ?? {}),
      notes: List<String>.from(json["notes"] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "revenue_billed": revenueBilled,
      "revenue_collected": revenueCollected,
      "expense_agreed": expenseAgreed,
      "expense_recorded": expenseRecorded,
      "vendor_expense": vendorExpense.toJson(),
      "profit_projected": profitProjected,
      "profit_actual": profitActual,
      "product_loss_units": productLossUnits.toJson(),
      "notes": notes,
    };
  }
}

class VendorExpense {
  final num totalAmount;
  final num paidAmount;
  final num pendingAmount;

  VendorExpense({
    required this.totalAmount,
    required this.paidAmount,
    required this.pendingAmount,
  });

  factory VendorExpense.fromJson(Map<String, dynamic> json) {
    return VendorExpense(
      totalAmount: json["total_amount"] ?? 0,
      paidAmount: json["paid_amount"] ?? 0,
      pendingAmount: json["pending_amount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "total_amount": totalAmount,
      "paid_amount": paidAmount,
      "pending_amount": pendingAmount,
    };
  }
}

class ProductLossUnits {
  final num lost;
  final num dead;
  final num stillPending;

  ProductLossUnits({
    required this.lost,
    required this.dead,
    required this.stillPending,
  });

  factory ProductLossUnits.fromJson(Map<String, dynamic> json) {
    return ProductLossUnits(
      lost: json["lost"] ?? 0,
      dead: json["dead"] ?? 0,
      stillPending: json["still_pending"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "lost": lost,
      "dead": dead,
      "still_pending": stillPending,
    };
  }
}