// ─── lib/features/auth/supervisor/supervisor_repository.dart ───

import 'package:sem_group_new/features/auth/supervisor/supervisor_modal.dart';
import 'package:sem_group_new/network/api_client.dart';

class SupervisorRepository {
  final ApiClient _api = ApiClient();

  Future<List<SupervisorModel>> getSupervisors() async {
    final res = await _api.get("/getallSupervisor");
    return (res?['data'] as List? ?? [])
        .map((e) => SupervisorModel.fromJson(e))
        .toList();
  }

  // Future<bool> createSupervisor({
  //   required String name,
  //   required String phone,
  //   required String address,
  //   required String email,
  // }) async {
  //   final res = await _api.post("/createSupervisor", {
  //     "name": name,
  //     "phone_number": phone,
  //     "address": address,
  //     "email": email,
  //   });
  //   return res != null;
  // }
}