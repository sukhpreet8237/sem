import 'package:sem_group_new/features/auth/view/product_detail_screen.dart';

class ProductStatusRequest {

  final int quantity;
  final String remark;
  final ProductAction action;

  ProductStatusRequest({
    required this.quantity,
    required this.remark,
    required this.action,
  });

  Map<String, dynamic> toJson() {

    switch (action) {

      case ProductAction.lost:
        return {
          "lost": quantity,
          "remark": remark,
        };

      case ProductAction.dead:
        return {
          "dead": quantity,
          "remark": remark,
        };

      case ProductAction.repair:
        return {
          "repair_item": quantity,
          "remark": remark,
        };

      case ProductAction.productreturn:
        return {
          "returned": quantity,
          "remark": remark,
        };
    }
  }
}