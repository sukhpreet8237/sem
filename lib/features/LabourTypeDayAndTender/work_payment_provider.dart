// lib/features/work_payment/work_payment_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'work_payment_model.dart';
import 'work_payment_repository.dart';

typedef WorkPaymentKey = ({
String exhibitionId,
String userId,
});

final workPaymentProvider =
FutureProvider.family<
    WorkPaymentResponse,
    WorkPaymentKey>(
      (ref, key) async {
    return WorkPaymentRepository()
        .getWorkPayments(
      exhibitionId: key.exhibitionId,
      userId: key.userId,
    );
  },
);