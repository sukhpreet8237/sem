class UpdatePaymentRequest {

  final double? dealAmount;

  final double? advancePayment;

  final double? receivedPayment;

  UpdatePaymentRequest({

    this.dealAmount,

    this.advancePayment,

    this.receivedPayment,
  });

  Map<String,dynamic> toJson(){

    final map=<String,dynamic>{};

    if(dealAmount!=null){
      map["deal_amount"]=dealAmount;
    }

    if(advancePayment!=null){
      map["advance_payment"]=advancePayment;
    }

    if(receivedPayment!=null){
      map["received_payment"]=receivedPayment;
    }

    return map;
  }
}