class IncomingItemModel {
  final String productId;
  final String productName;
  final int totalQty;
  final int pendingQty;
  final int returnQty;
  final int lostQty;
  final int deadQty;
  final String remark;

  IncomingItemModel({
    required this.productId,
    required this.productName,
    required this.totalQty,
    required this.pendingQty,
    this.returnQty = 0,
    this.lostQty = 0,
    this.deadQty = 0,
    this.remark = "",

});

  IncomingItemModel copyWith({

    int? returnQty,

    int? lostQty,

    int? deadQty,

    String? remark,

  }) {

    return IncomingItemModel(

      productId: productId,

      productName: productName,

      totalQty: totalQty,

      pendingQty: pendingQty,

      returnQty: returnQty ?? this.returnQty,

      lostQty: lostQty ?? this.lostQty,

      deadQty: deadQty ?? this.deadQty,

      remark: remark ?? this.remark,

    );

  }
}

