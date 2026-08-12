import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_model.dart';
import 'package:sem_group_new/features/auth/repository/client_repository.dart';
import 'package:sem_group_new/shared/widgets/location_picker_widget.dart';
import '../../../utils/app_toast.dart';

class ClientFormSheet extends ConsumerStatefulWidget {
  final Client? client;
  final Function(String clientId)? onCreated;

  const ClientFormSheet({
    super.key,
    this.client,
    this.onCreated,
  });

  @override
  ConsumerState<ClientFormSheet> createState() =>
      _ClientFormSheetState();
}

class _ClientFormSheetState
    extends ConsumerState<ClientFormSheet> {

  final _formKey = GlobalKey<FormState>();

  final clientNameCtrl = TextEditingController();

  final companyNameCtrl = TextEditingController();

  //final emailCtrl = TextEditingController();

  final phoneCtrl = TextEditingController();

  final addressCtrl = TextEditingController();

 // final remarksCtrl = TextEditingController();

  bool loading = false;

  String? country;
  String? stateName;
  String? city;

  @override
  void initState() {
    super.initState();

    if (widget.client != null) {

      clientNameCtrl.text = widget.client!.clientName;

      companyNameCtrl.text = widget.client!.companyName;

    //  emailCtrl.text = widget.client!.email;

      phoneCtrl.text = widget.client!.phone;

      addressCtrl.text = widget.client!.address;

     // remarksCtrl.text = widget.client!.remarks;

     // country = widget.client!.country;

    //  stateName = widget.client!.state;

    //  city = widget.client!.city;
    }
  }

  @override
  void dispose() {

    clientNameCtrl.dispose();
    companyNameCtrl.dispose();
   // emailCtrl.dispose();
    phoneCtrl.dispose();
    addressCtrl.dispose();
   // remarksCtrl.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final isEdit =
        widget.client != null;

    return Scaffold(
        backgroundColor: Colors.white,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          90 + MediaQuery.of(context).padding.top,
        ),

        child: SafeArea(
          bottom: false,

          child: Container(
            color: Colors.white,

            padding: const EdgeInsets.fromLTRB(
              16,
              30,
              16,
              10,
            ),

            child: Row(
              children: [

                Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,

                    borderRadius:
                    BorderRadius.circular(14),
                  ),

                  child: Icon(
                    isEdit
                        ? Icons.edit_rounded
                        : Icons.person_add_alt_1,
                    color: Colors.teal,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        isEdit
                            ? "Edit Client"
                            : "Create Client",

                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "Manage client details",

                        style: TextStyle(
                          fontSize: 12,
                          color:
                          Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(
                    Icons.close_rounded,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: SafeArea(
        top: false,

        child: SingleChildScrollView(
          keyboardDismissBehavior:
          ScrollViewKeyboardDismissBehavior
              .onDrag,

          padding: EdgeInsets.fromLTRB(
            16,
            12,
            16,
            MediaQuery.of(context)
                .viewInsets
                .bottom +
                20,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                _field(
                  "Client Name",
                  clientNameCtrl,
                  required: true,
                  icon:
                  Icons.person_outline,
                ),

                _field(
                  "Company Name",
                  companyNameCtrl,
                  required: true,
                  icon:
                  Icons.business_outlined,
                ),

                // _field(
                //   "Email",
                //   emailCtrl,
                //   required: true,
                //   isEmail: true,
                //   icon:
                //   Icons.email_outlined,
                // ),

                _field(
                  "Phone",
                  phoneCtrl,
                  required: true,
                  isPhone: true,
                  icon:
                  Icons.phone_outlined,
                ),

                const SizedBox(height: 8),

                // StyledLocationPicker(
                //   initialCountry:
                //   country,
                //
                //   initialState:
                //   stateName,
                //
                //   initialCity:
                //   city,
                //
                //   onSelected:
                //       (c, s, ci) {
                //
                //     country = c.name;
                //     stateName = s.name;
                //     city = ci.name;
                //   },
                // ),

                const SizedBox(height: 14),

                _field(
                  "Address",
                  addressCtrl,
                  required: true,
                 // maxLines: 3,
                  icon:
                  Icons.location_on_outlined,
                ),

                // _field(
                //   "Remarks",
                //   remarksCtrl,
                //   required: true,
                //   //maxLines: 3,
                //   icon:
                //   Icons.notes_outlined,
                // ),

                const SizedBox(height: 26),

                SizedBox(
                  width: double.infinity,
                  height: 54,

                  child: ElevatedButton(
                    style:
                    ElevatedButton
                        .styleFrom(
                      backgroundColor:
                      Colors.teal,

                      foregroundColor:
                      Colors.white,

                      elevation: 2,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius
                            .circular(
                          16,
                        ),
                      ),
                    ),

                    onPressed:
                    loading
                        ? null
                        : _submit,

                    child: loading
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child:
                      CircularProgressIndicator(
                        strokeWidth:
                        2.4,
                        color:
                        Colors
                            .white,
                      ),
                    )
                        : Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,

                      children: [

                        Icon(
                          isEdit
                              ? Icons
                              .edit_rounded
                              : Icons
                              .add_rounded,
                        ),

                        const SizedBox(
                            width: 8),

                        Text(
                          isEdit
                              ? "Update Client"
                              : "Create Client",

                          style:
                          const TextStyle(
                            fontSize:
                            15,
                            fontWeight:
                            FontWeight
                                .w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
      String label,
      TextEditingController ctrl, {

        bool required = false,
        bool isEmail = false,
        bool isPhone = false,
        int maxLines = 1,
        IconData? icon,
      }) {

    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 14,
      ),

      child: TextFormField(
        controller: ctrl,

        maxLines: maxLines,

        keyboardType: isPhone
            ? TextInputType.phone
            : isEmail
            ? TextInputType
            .emailAddress
            : TextInputType.text,

        inputFormatters: isPhone
            ? [
          FilteringTextInputFormatter.digitsOnly,

          LengthLimitingTextInputFormatter(10,),
        ] : [],

        validator: (v) {

          final value = v?.trim() ?? '';

          if (required && value.isEmpty) {
            return "$label is required";
          }

          if (isEmail &&
              value.isNotEmpty) {

            final regex = RegExp(
              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
            );

            if (!regex.hasMatch(
                value)) {

              return "Enter valid email";
            }
          }

          if (isPhone) {

            if (!RegExp(
              r'^[0-9]{10}$',
            ).hasMatch(value)) {

              return "Enter valid 10 digit phone";
            }
          }

          return null;
        },

        decoration: InputDecoration(
          labelText: label,

          prefixIcon: Icon(
            icon,
            color: Colors.teal,
            size: 20,
          ),

          filled: true,

          fillColor:
          Colors.grey.shade50,

          contentPadding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),

          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),

            borderSide:
            BorderSide.none,
          ),

          enabledBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),

            borderSide:
            BorderSide(
              color:
              Colors.grey.shade300,
            ),
          ),

          focusedBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),

            borderSide:
            const BorderSide(
              color: Colors.teal,
              width: 1.5,
            ),
          ),

          errorBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),

            borderSide:
            const BorderSide(
              color: Colors.red,
            ),
          ),

          focusedErrorBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),

            borderSide:
            const BorderSide(
              color: Colors.red,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    // final selectedCountry =
    //     country ??
    //         widget.client?.country;

    // final selectedState =
    //     stateName ??
    //         widget.client?.state;

    // final selectedCity =
    //     city ??
    //         widget.client?.city;

    // if (selectedCountry == null ||
    //     selectedCountry
    //         .trim()
    //         .isEmpty) {
    //
    //   AppToast.error(
    //     "Please select country",
    //   );
    //
    //   return;
    // }

    // if (selectedState == null ||
    //     selectedState
    //         .trim()
    //         .isEmpty) {
    //
    //   AppToast.error(
    //     "Please select state",
    //   );
    //
    //   return;
    // }

    // if (selectedCity == null ||
    //     selectedCity
    //         .trim()
    //         .isEmpty) {
    //
    //   AppToast.error(
    //     "Please select city",
    //   );
    //
    //   return;
   // }

  //  setState(() => loading = true);

    try {

      final repo =
      ClientRepository();

      final body = {

        "clientName": clientNameCtrl.text,

        "companyName": companyNameCtrl.text,

      //  "email": emailCtrl.text,

        "phoneNumber": phoneCtrl.text,

       // "country": selectedCountry,

     //   "state": selectedState,

      //  "city": selectedCity,

        "address": addressCtrl.text,

     //   "remarks": remarksCtrl.text,
      };

      late String clientId;

      if (widget.client == null) {

        clientId =
        await repo.addClient(
          body,
        );

      } else {

        await repo.updateClient(
          widget.client!.id,
          body,
        );

        clientId =
            widget.client!.id;
      }

      widget.onCreated?.call(
        clientId,
      );

      if (mounted) {
        Navigator.pop(context);
      }

    } catch (e) {

      AppToast.error(
        "Operation failed",
      );

    } finally {

      if (mounted) {
        setState(() => loading = false);
      }
    }
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/client_model.dart';
// import 'package:sem_group_new/features/auth/repository/client_repository.dart';
// import 'package:sem_group_new/shared/widgets/location_picker_widget.dart';
// import '../../../utils/app_toast.dart';
// import 'package:flutter/services.dart';
//
// class ClientFormSheet extends ConsumerStatefulWidget {
//   final Client? client;
//   final Function(String clientId)? onCreated;
//
//   const ClientFormSheet({
//     super.key,
//     this.client,
//     this.onCreated,
//   });
//
//   @override
//   ConsumerState<ClientFormSheet> createState() =>
//       _ClientFormSheetState();
// }
//
// class _ClientFormSheetState extends ConsumerState<ClientFormSheet> {
//   final _formKey = GlobalKey<FormState>();
//
//   final clientNameCtrl = TextEditingController();
//   final companyNameCtrl = TextEditingController();
//   final emailCtrl = TextEditingController();
//   final phoneCtrl = TextEditingController();
//   final zipCtrl = TextEditingController();
//   final addressCtrl = TextEditingController();
//   final remarksCtrl = TextEditingController();
//
//   bool loading = false;
//
//   String? country;
//   String? stateName;
//   String? city;
//
//   @override
//   void initState() {
//     super.initState();
//
//     /// EDIT MODE PREFILL
//     if (widget.client != null) {
//       clientNameCtrl.text = widget.client!.clientName;
//       companyNameCtrl.text = widget.client!.companyName;
//       emailCtrl.text = widget.client!.email;
//       phoneCtrl.text = widget.client!.phone;
//       zipCtrl.text = widget.client!.zipCode;
//       addressCtrl.text = widget.client!.address;
//       remarksCtrl.text = widget.client!.remarks;
//
//       country = widget.client!.country;
//       stateName = widget.client!.state;
//       city = widget.client!.city;
//     }
//   }
//
//   @override
//   void dispose() {
//     clientNameCtrl.dispose();
//     companyNameCtrl.dispose();
//     emailCtrl.dispose();
//     phoneCtrl.dispose();
//     zipCtrl.dispose();
//     addressCtrl.dispose();
//     remarksCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isEdit = widget.client != null;
//
//     return SafeArea(
//       child: Padding(
//         padding: EdgeInsets.only(
//           left: 16,
//           right: 16,
//           top: 16,
//           bottom:
//           MediaQuery.of(context)
//               .viewInsets
//               .bottom +
//               MediaQuery.of(context)
//                   .padding
//                   .bottom +
//               24,
//         ),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Text(
//                   isEdit ? "Edit Client" : "Create Client",
//                   style: const TextStyle(
//                       fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 16),
//
//
//                 _field("Client Name", clientNameCtrl, required: true),
//                 _field("Company Name", companyNameCtrl, required: true),
//                 _field(
//                   "Email",
//                   emailCtrl,
//                   required: true,
//                   isEmail: true,
//                 ),
//                 _field(
//                   "Phone",
//                   phoneCtrl,
//                   required: true,
//                   isPhone: true,
//                 ),
//
//                 // _field("Client Name", clientNameCtrl),
//                 // _field("Company Name", companyNameCtrl),
//                 // _field("Email", emailCtrl),
//                 // _field("Phone", phoneCtrl),
//
//                 const SizedBox(height: 16),
//
//                 /// 🌍 REUSABLE STYLED LOCATION PICKER
//                 StyledLocationPicker(
//                   initialCountry: country,
//                   initialState: stateName,
//                   initialCity: city,
//
//                   onSelected: (c, s, ci) {
//                     country = c.name;
//                     stateName = s.name;
//                     city = ci.name;
//                   },
//                 ),
//
//                 const SizedBox(height: 12),
//
//                // _field("Zip Code", zipCtrl),
//                 _field(
//                   "Address",
//                   addressCtrl,
//                   required: true,
//                   maxLines: 1,
//                 ),
//
//                 _field(
//                   "Remarks",
//                   remarksCtrl,
//                   required: true,
//                   maxLines: 1,
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 SizedBox(
//                   width: double.infinity,
//                   height: 54,
//
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.teal,
//                       foregroundColor: Colors.white,
//
//                       elevation: 2,
//
//                       shape: RoundedRectangleBorder(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                       ),
//                     ),
//
//                     onPressed:
//                     loading ? null : _submit,
//
//                     child: loading
//                         ? const SizedBox(
//                       height: 22,
//                       width: 22,
//                       child:
//                       CircularProgressIndicator(
//                         strokeWidth: 2.4,
//                         color: Colors.white,
//                       ),
//                     )
//                         : Row(
//                       mainAxisAlignment:
//                       MainAxisAlignment.center,
//
//                       children: [
//
//                         Icon(
//                           isEdit
//                               ? Icons.edit_rounded
//                               : Icons.add_rounded,
//                         ),
//
//                         const SizedBox(width: 8),
//
//                         Text(
//                           isEdit
//                               ? "Update Client"
//                               : "Create Client",
//
//                           style: const TextStyle(
//                             fontSize: 15,
//                             fontWeight:
//                             FontWeight.w700,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   Widget _field(
//       String label,
//       TextEditingController ctrl, {
//         bool required = false,
//         bool isEmail = false,
//         bool isPhone = false,
//         int maxLines = 1,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextFormField(
//         controller: ctrl,
//         maxLines: maxLines,
//         keyboardType: isPhone
//             ? TextInputType.phone
//             : isEmail
//             ? TextInputType.emailAddress
//             : TextInputType.text,
//
//         inputFormatters: isPhone
//             ? [
//           FilteringTextInputFormatter.digitsOnly,
//           LengthLimitingTextInputFormatter(
//             10,
//           ),
//         ]
//             : [],
//
//         validator: (v) {
//
//           final value = v?.trim() ?? '';
//
//           /// REQUIRED VALIDATION
//           if (required && value.isEmpty) {
//             return "$label is required";
//           }
//
//           /// EMAIL VALIDATION
//           if (isEmail && value.isNotEmpty) {
//
//             final regex = RegExp(
//               r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
//             );
//
//             if (!regex.hasMatch(value)) {
//               return "Enter valid email";
//             }
//           }
//
//           /// PHONE VALIDATION
//           if (isPhone) {
//
//             if (value.isEmpty) {
//               return "Phone number is required";
//             }
//
//             if (!RegExp(r'^[0-9]{10}$')
//                 .hasMatch(value)) {
//
//               return "Enter valid 10 digit phone";
//             }
//           }
//
//           return null;
//         },
//
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey.shade50,
//
//           contentPadding:
//           const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 18,
//           ),
//
//           border: OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(16),
//             borderSide: BorderSide.none,
//           ),
//
//           enabledBorder: OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(16),
//             borderSide: BorderSide(
//               color: Colors.grey.shade300,
//             ),
//           ),
//
//           focusedBorder: OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(16),
//             borderSide: const BorderSide(
//               color: Colors.teal,
//               width: 1.5,
//             ),
//           ),
//
//           errorBorder: OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(16),
//             borderSide: const BorderSide(
//               color: Colors.red,
//             ),
//           ),
//
//           focusedErrorBorder:
//           OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(16),
//             borderSide: const BorderSide(
//               color: Colors.red,
//               width: 1.5,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   // Widget _field(String label, TextEditingController ctrl) {
//   //   return Padding(
//   //     padding: const EdgeInsets.only(bottom: 12),
//   //     child: TextFormField(
//   //       controller: ctrl,
//   //       validator: (v) =>
//   //       v == null || v.isEmpty ? "Required" : null,
//   //       decoration: InputDecoration(
//   //         labelText: label,
//   //         border: const OutlineInputBorder(),
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     if (country == null || stateName == null || city == null) {
//       AppToast.error("Please select country, state and city");
//       return;
//     }
//
//     setState(() => loading = true);
//
//     try {
//       final repo = ClientRepository();
//
//       ///////// required (client name, company name, country, state, city ,phone)
//
//       final body = {
//         "clientName": clientNameCtrl.text,
//         "companyName": companyNameCtrl.text,
//         "email": emailCtrl.text,
//         "phone": phoneCtrl.text,
//         "country": country,
//         "state": stateName,
//         "city": city,
//      //   "zipCode": zipCtrl.text,
//         "address": addressCtrl.text,
//         "remarks": remarksCtrl.text,
//       };
//
//       late String clientId;
//
//       if (widget.client == null) {
//         clientId = await repo.addClient(body);
//       } else {
//         await repo.updateClient(widget.client!.id, body);
//         clientId = widget.client!.id;
//       }
//
//       widget.onCreated?.call(clientId);
//
//       if (mounted) Navigator.pop(context);
//     } catch (e) {
//       AppToast.error("Operation failed");
//     } finally {
//       if (mounted) setState(() => loading = false);
//     }
//   }
// }