import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/LabourTypeDayAndTender/work_payment_model.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/repository/labour_repository.dart';
import 'package:sem_group_new/features/auth/sublabour/add_person_sheet.dart';
import 'package:sem_group_new/features/auth/sublabour/person_model.dart';
import 'package:sem_group_new/features/auth/sublabour/person_provider.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';


import 'work_payment_repository.dart';

class AddWorkPaymentSheet extends ConsumerStatefulWidget {
  final String exhibitionId;
  final String userId;
  final VoidCallback onSuccess;
  final WorkPayment? editingPayment;
  final String labourId;

  const AddWorkPaymentSheet({
    super.key,
    required this.exhibitionId,
    required this.labourId,
    required this.userId,
    required this.onSuccess,
    this.editingPayment,
  });

  @override
  ConsumerState<AddWorkPaymentSheet> createState() =>
      _AddWorkPaymentSheetState();
}

class _AddWorkPaymentSheetState
    extends ConsumerState<AddWorkPaymentSheet> {

 // String workType = "DAY_WAGE";

  String workType = "WAGES";
 // Person? selectedPerson;

  String? selectedPersonId;

  // final labourTypeController =
  // TextEditingController();

  final pmsController =
  TextEditingController();


  final wageDaysController =
  TextEditingController();

  final stallNameController =
  TextEditingController();

  final stallNoController =
  TextEditingController();

  final sizeController =
  TextEditingController();

  final rateController =
  TextEditingController();

  final remarksController =
  TextEditingController();

  bool isLoading = false;

  // Future<void> submit() async {
  //
  //   // if (selectedPersonId == null ||
  //   //     selectedPersonId!.isEmpty) {
  //   //   ScaffoldMessenger.of(context).showSnackBar(
  //   //     const SnackBar(
  //   //       content: Text("Please Select Person"),
  //   //     ),
  //   //   );
  //   //   return;
  //   // }
  //
  //   if (workType == "WAGES") {
  //     if (selectedPersonId == null ||
  //         selectedPersonId!.isEmpty) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Please Select Person"),
  //         ),
  //       );
  //       return;
  //     }
  //   }
  //
  //   try {
  //
  //     setState(() {
  //       isLoading = true;
  //     });
  //
  //     Map<String, dynamic> body = {
  //
  //       "exhibition": widget.exhibitionId,
  //
  //      // "person": selectedPerson!.id,
  //       "person": selectedPersonId,
  //
  //       "workType": workType,
  //
  //       "rate": rateController.text,
  //
  //       "remarks": remarksController.text,
  //
  //       "createdBy": widget.userId,
  //     };
  //
  //     if (workType == "WAGES") {
  //       body.addAll({
  //
  //       //
  //         //
  //         //
  //         //
  //         //  "labourType": labourTypeController.text,
  //
  //         "wageDays": wageDaysController.text,
  //       });
  //
  //     } else {
  //
  //       body.addAll({
  //
  //         "stallName": stallNameController.text,
  //
  //         "stallNo": stallNoController.text,
  //
  //         "size": sizeController.text,
  //       });
  //     }
  //
  //     if (widget.editingPayment == null) {
  //
  //       await WorkPaymentRepository().createWorkPayment(
  //         token: SessionManager.token,
  //         body: body,
  //       );
  //
  //     } else {
  //
  //       await WorkPaymentRepository().updateWorkPayment(
  //         token: SessionManager.token,
  //         workId: widget.editingPayment!.id,
  //         body: body,
  //       );
  //
  //       widget.onSuccess?.call();
  //
  //       Navigator.pop(context);
  //
  //     }
  //
  //     // await WorkPaymentRepository().createWorkPayment(
  //     //   token: SessionManager.token,
  //     //   body: body,
  //     // );
  //
  //     widget.onSuccess();
  //
  //     if (mounted) {
  //       Navigator.pop(context);
  //     }
  //
  //   } catch (e) {
  //
  //     ScaffoldMessenger.of(context)
  //         .showSnackBar(
  //       SnackBar(
  //         content: Text(
  //           e.toString(),
  //         ),
  //       ),
  //     );
  //
  //   } finally {
  //
  //     if (mounted) {
  //
  //       setState(() {
  //         isLoading = false;
  //       });
  //     }
  //   }
  // }


  Future<void> submit() async {
    // ─────────────────────────────────────────
    // WAGES VALIDATION
    // ─────────────────────────────────────────

    if (workType == "WAGES") {
      if (selectedPersonId == null ||
          selectedPersonId!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select person"),
          ),
        );
        return;
      }

      if (wageDaysController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter wage days"),
          ),
        );
        return;
      }
    }

    // ─────────────────────────────────────────
    // TENDER VALIDATION
    // ─────────────────────────────────────────

    if (workType == "TENDER") {
      if (pmsController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter PMS"),
          ),
        );
        return;
      }
    }

    // ─────────────────────────────────────────
    // RATE VALIDATION
    // ─────────────────────────────────────────

    if (rateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter rate"),
        ),
      );
      return;
    }

    final double? rate =
    double.tryParse(rateController.text.trim());

    if (rate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid rate"),
        ),
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      // ───────────────────────────────────────
      // COMMON STALL DATA
      // ───────────────────────────────────────

      final Map<String, dynamic> body = {
        "stallType": workType,
        "stall_no": stallNoController.text.trim(),
        "stall_name": stallNameController.text.trim(),
        "stall_size": sizeController.text.trim(),
        "remarks": remarksController.text.trim(),
        "rate": rate,
      };

      // ───────────────────────────────────────
      // WAGES
      // ───────────────────────────────────────

      if (workType == "WAGES") {
        final double? wageDays =
        double.tryParse(
          wageDaysController.text.trim(),
        );

        if (wageDays == null) {
          throw Exception(
            "Please enter valid wage days",
          );
        }

        body["person"] = selectedPersonId;
        body["wageDays"] = wageDays;
      }

      // ───────────────────────────────────────
      // TENDER
      // ───────────────────────────────────────

      if (workType == "TENDER") {
        final double? pms =
        double.tryParse(
          pmsController.text.trim(),
        );

        if (pms == null) {
          throw Exception(
            "Please enter valid PMS",
          );
        }

        body["pms"] = pms;
      }

      debugPrint(
        "ADD STALL LABOUR => ${widget.labourId}",
      );

      debugPrint(
        "ADD STALL EXHIBITION => ${widget.exhibitionId}",
      );

      debugPrint(
        "ADD STALL BODY => $body",
      );

      await LabourRepository().addNewStall(
        labourId: widget.labourId,
        exhibitionId: widget.exhibitionId,
        body: body,
      );

      if (!mounted) return;

      widget.onSuccess();

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Stall added successfully",
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              "Exception: ",
              "",
            ),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }


  @override
  void initState() {
    super.initState();

    if (widget.editingPayment != null) {
      final payment = widget.editingPayment!;

      workType = payment.workType;

    //  selectedPersonId = payment.id;
      selectedPersonId = payment.personId;

    //  labourTypeController.text = payment.labourType ?? "";

      wageDaysController.text = payment.wageDays?.toString() ?? "";

      stallNameController.text = payment.stallName ?? "";

      stallNoController.text = payment.stallNo ?? "";

      sizeController.text = payment.size?.toString() ?? "";

      rateController.text = payment.rate.toString();

      remarksController.text = payment.remarks;
    }
  }

  @override
  void dispose() {

  //  labourTypeController.dispose();
    pmsController.dispose();
    wageDaysController.dispose();
    stallNameController.dispose();
    stallNoController.dispose();
    sizeController.dispose();
    rateController.dispose();
    remarksController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final personsAsync =
    ref.watch(personProvider);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom:
        MediaQuery.of(context)
            .viewInsets
            .bottom +
            20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize:
          MainAxisSize.min,
          children: [

            const Text(
              "Add Work Payment",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// WORK TYPE

            AppDropdown<String>(
              value: workType,
              label: "Work Type",
              prefixIcon: Icons.work_outline_rounded,
              items: const ["WAGES", "TENDER"],
              itemLabel: (v) => v == "WAGES" ? "Wages" : "Tender",

              onChanged: (v) {
                if (v == null) return;

                setState(() {
                  workType = v;

                  if (workType == "TENDER") {
                    selectedPersonId = null;
                  }
                });
              },
            ),

            const SizedBox(height: 12),

            /// PERSON DROPDOWN

            personsAsync.when(

              loading: () =>
              const CircularProgressIndicator(),

              error: (e, s) =>
                  Text(
                    e.toString(),
                  ),

              data: (persons) {

                return Column(
                  children: [

                   // DropdownButtonFormField<Person>(
                   //  DropdownButtonFormField<String>(
                   //    value: selectedPersonId,
                   //   // value: selectedPerson,
                   //
                   //    decoration:
                   //    const InputDecoration(
                   //      border:
                   //      OutlineInputBorder(),
                   //      labelText:
                   //      "Select Person",
                   //    ),
                   //
                   //    // items: persons.map((person) {
                   //    //
                   //    //   return DropdownMenuItem<Person>(
                   //    //
                   //    //     value: person,
                   //
                   //    items: persons.map((person) {
                   //      return DropdownMenuItem<String>(
                   //        value: person.id,
                   //
                   //        child: Text(
                   //          person.name,
                   //        ),
                   //      );
                   //
                   //    }).toList(),
                   //
                   //      onChanged: (value) {
                   //        setState(() {
                   //          selectedPersonId = value;
                   //        });
                   //      }
                   //
                   //    // onChanged: (value) {
                   //    //
                   //    //   setState(() {
                   //    //     selectedPerson =
                   //    //         value;
                   //    //   });
                   //    // },
                   //  ),


                    if (workType == "WAGES") ...[
                      const Text(
                        "Person",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                AppDropdown<String>(
                value: selectedPersonId,
                label: "Select Person",
                prefixIcon: Icons.person_outline_rounded,
                searchHint: "Search person...",

                items: persons.map((person) => person.id).toList(),
                itemLabel: (id) =>
                    persons.firstWhere((p) => p.id == id).name,

                onChanged: (value) {
                setState(() {
                selectedPersonId = value;
                });
                }
                ),

                      const SizedBox(height: 16),
                    ],

                    Align(
                      alignment: Alignment.centerRight,

                      child: TextButton.icon(

                        onPressed: () async {

                          final result = await showModalBottomSheet(

                            context: context,

                            isScrollControlled:
                            true,

                            builder: (_) =>
                             AddPersonSheet(token: SessionManager.token,),
                          );

                          if (result == true) {
                            ref.invalidate(personProvider);

                            setState(() {
                              selectedPersonId = null;
                            });
                          }

                          // if (result == true) {
                          //
                          //   ref.invalidate(personProvider,);
                          //   setState(() {
                          //     selectedPerson = null;
                          //   });
                          // }
                        },

                        icon:
                        const Icon(
                          Icons.add,
                        ),

                        label:
                        const Text(
                          "Add Person",
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 12),

            const SizedBox(height: 12),

            TextField(
              controller: stallNoController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Stall Number",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: stallNameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Stall Name",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: sizeController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Stall Size",
              ),
            ),

            const SizedBox(height: 12),


            if (workType == "WAGES") ...[
              TextField(
                controller: wageDaysController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Wage Days",
                ),
              ),

              const SizedBox(height: 12),
            ],

            if (workType == "TENDER") ...[
              TextField(
                controller: pmsController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "PMS",
                ),
              ),

              const SizedBox(height: 12),
            ],

            const SizedBox(height: 12),

            TextField(
              controller:
              rateController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                border:
                OutlineInputBorder(),
                labelText:
                "Rate",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller:
              remarksController,
              maxLines: 3,
              decoration:
              const InputDecoration(
                border:
                OutlineInputBorder(),
                labelText:
                "Remarks",
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width:
              double.infinity,
              height: 55,
              child:
              ElevatedButton(
                onPressed:
                isLoading
                    ? null
                    : submit,
                child:
                isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                  "Submit",
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}