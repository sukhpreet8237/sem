// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
// import 'package:sem_group_new/network/api_client.dart';
// import 'outgoing_form_provider.dart';
//
// Future<void> submitOutgoing(WidgetRef ref) async {
//   final form = ref.read(outgoingFormProvider);
//   final api = ApiClient();
//
//   print("🟡 SUBMIT STARTED");
//   print("🟡 Exhibition: ${form.exhibition?.id}");
//   print("🟡 Warehouse: ${form.warehouse?.id}");
//   print("🟡 Transporter: ${form.transporter?.id}");
//   print("🟡 Vehicle: ${form.vehicleNo}");
//   print("🟡 ITEMS COUNT: ${form.items.length}");
//
//   for (var i = 0; i < form.items.length; i++) {
//     print(
//       "🟡 ITEM $i → id=${form.items[i].product.id}, qty=${form.items[i].quantity}",
//     );
//   }
//
//   final body = {
//     "exhibition_id": form.exhibition!.id,
//     "from_warehouse": form.warehouse!.id,
//     "transporter_id": form.transporter!.id,
//     "vehicle_no": form.vehicleNo,
//     "items": form.items.map((e) => {
//       "item_id": e.product.id,
//       "quantity": e.quantity,
//     }).toList(),
//   };
//
//   print("🟡 FINAL BODY:");
//   print(body);
//
//   final res = await api.postJson(
//     "/createoutgoingdocument",
//     body,
//   );
//
//   print("🟢 API RESPONSE:");
//   print(res);
//
//   final model = TransportLetterModel.fromApi(res?['data']);
//
//   ref.read(transportLetterProvider.notifier).state = model;
// }
//



import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
import 'package:sem_group_new/network/api_client.dart';
import 'outgoing_form_provider.dart';

Future<void> submitOutgoing(WidgetRef ref) async {
  final notifier = ref.read(outgoingFormProvider.notifier);
  final form = ref.read(outgoingFormProvider);

  notifier.setLoading(true); // ✅ START LOADING

  try {
    final api = ApiClient();

    final body = {
      "exhibition_id": form.exhibition!.id,
      "from_warehouse": form.warehouse!.id,
      "transporter_id": form.transporter!.id,
      "vehicle_no": form.vehicleNo,
      "purposes": form.purposes.map((e) => {
        "purpose": e.purpose,
        "amount": e.amount,
      }).toList(),

      "remarks": form.remarks,
      "items": form.items.map((e) => {
        "item_id": e.product.id,
        "quantity": e.quantity,
      }).toList(),
    };

    final res = await api.postJson(
      "/createoutgoingdocument",
      body,requireAuth: true
    );


    for (final item in form.items) {
      print("Product ID : ${item.product.id}");
      print("Product Name : ${item.product.name}");
      print("Quantity : ${item.quantity}");
    }

    final data = res?['data'];
    if (data == null) throw Exception("API returned null data");

    final model = TransportLetterModel.fromApi(data);

   // final model = TransportLetterModel.fromApi(res?['data']);

    ref.read(transportLetterProvider.notifier).state = model;

  } catch (e) {
    print("❌ Submit Error: $e");
    rethrow;
  } finally {
    notifier.setLoading(false); // ✅ STOP LOADING
  }
}