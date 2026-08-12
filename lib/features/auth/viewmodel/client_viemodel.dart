import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sem_group_new/features/auth/model/add_exhibition_request_in_client.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/client_summary_model.dart';
import 'package:sem_group_new/features/auth/model/update_payment_request_model.dart';
import 'package:sem_group_new/features/auth/model/update_stall-request_model.dart';
import 'package:sem_group_new/features/auth/repository/exhibition__repository.dart';
import 'package:sem_group_new/shared/widgets/add_stall_request.dart';
import 'package:sem_group_new/utils/app_toast.dart';
import '../model/client_model.dart';
import '../model/exhibition_clients_models.dart' as CLientsInsideExhibitions;
import '../repository/client_repository.dart';

/// PROVIDER
final clientProvider =
StateNotifierProvider<ClientNotifier, AsyncValue<List<Client>>>(
      (ref) => ClientNotifier(),
);

/// CLIENT DETAIL
final clientDetailProvider =
FutureProvider.family<Client, String>((ref, id) async {
  final repo = ClientRepository();
  return repo.getClientDetail(id);
});

final exhibitionClientsProvider =
FutureProvider.family<List<CLientsInsideExhibitions.ExhibitionClient>, String>(
      (ref, exhibitionId) async {
    final repo = ExhibitionRepository();
    final result = await repo.getExhibitionClients(exhibitionId);
    return result.cast<CLientsInsideExhibitions.ExhibitionClient>(); // ← cast
  },
);


final clientSummaryProvider =
FutureProvider.family<ClientSummary, String>(
      (ref, clientId) {
    return ClientRepository().getClientSummary(clientId);
  },
);

final clientExhibitionsProvider = FutureProvider.family<List<ClientExhibition>, String>(
      (ref, clientId) {
    return ClientRepository().getClientExhibitions(clientId);
  },
);

/// NOTIFIER
class ClientNotifier extends StateNotifier<AsyncValue<List<Client>>> {
  ClientNotifier() : super(const AsyncLoading()) {
    load();
  }

  final repo = ClientRepository();

  Future<void> load() async {
    try {
      final data = await repo.getClients();
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> delete(String id) async {
    try {
      await repo.deleteClient(id);

      state.whenData((list) {
        state = AsyncData(
          list.where((c) => c.id != id).toList(),
        );
      });


    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> addClientToExhibition({
    required String clientId,
    required String exhibitionId,
    required AddExhibitionRequest request,
  }) async {

    try {

      await repo.addExhibition(
        clientId: clientId,
        exhibitionId: exhibitionId,
        request: request,
      );

      AppToast.success(
        "Client added successfully",
      );

    } catch(e){

      AppToast.error(e.toString());

      rethrow;
    }
  }


  Future<void> addStall({

    required String clientId,

    required String exhibitionId,

    required AddStallRequest request,

  })async{

    await repo.addStall(

      clientId: clientId,

      exhibitionId: exhibitionId,

      request: request,
    );
  }


  Future<void> updateStall({

    required String clientId,

    required String exhibitionId,

    required String stallId,

    required UpdateStallRequest request,

  })async{

    await repo.updateStall(

      clientId: clientId,

      exhibitionId: exhibitionId,

      stallId: stallId,

      request: request,

    );

  }

  Future<void> updatePayment({

    required String clientId,

    required String exhibitionId,

    required String stallId,

    required UpdatePaymentRequest request,

  })async{

    await repo.updatePayment(

      clientId: clientId,

      exhibitionId: exhibitionId,

      stallId: stallId,

      request: request,

    );

  }

}

//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import '../model/client_model.dart';
// import '../repository/client_repository.dart';
//
// final clientProvider =
// StateNotifierProvider<ClientNotifier, List<Client>>(
//       (ref) => ClientNotifier(),
// );
//
// final clientDetailProvider =
// FutureProvider.family<Client, String>((ref, id) async {
//   final repo = ClientRepository();
//   return repo.getClientDetail(id);
// });
//
//
// class ClientNotifier extends StateNotifier<List<Client>> {
//   ClientNotifier() : super([]);
//
//   final repo = ClientRepository();
//
//   Future<void> load() async {
//     final data = await repo.getClients();
//     state = data;
//   }
//
//   Future<void> delete(String id) async {
//     await repo.deleteClient(id);
//     state = state.where((c) => c.id != id).toList();
//   }
// }
