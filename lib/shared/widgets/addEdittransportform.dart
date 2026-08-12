// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
//
// class TransporterFormScreen extends ConsumerStatefulWidget {
//   final TransporterModel? transporter;
//   const TransporterFormScreen({this.transporter, super.key});
//
//   @override
//   ConsumerState createState() => _TransporterFormScreenState();
// }
//
// class _TransporterFormScreenState
//     extends ConsumerState<TransporterFormScreen> {
//
//   final _formKey = GlobalKey<FormState>();
//
//   late TextEditingController name;
//   late TextEditingController mobile;
//   late TextEditingController address;
//   late TextEditingController country;
//   late TextEditingController city;
//   late TextEditingController state;
//   late TextEditingController vehicle;
//
//   @override
//   void initState() {
//     super.initState();
//     final t = widget.transporter;
//     name = TextEditingController(text: t?.name ?? '');
//     mobile = TextEditingController(text: t?.phone ?? '');
//     address = TextEditingController(text: t?.address ?? '');
//     city = TextEditingController(text: t?.city ?? '');
//     state = TextEditingController(text: t?.state ?? '');
//     country = TextEditingController(text: t?.country ?? "");
//    // vehicle = TextEditingController(text: t?.vehicleType ?? '');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.transporter == null
//             ? 'Add Transporter'
//             : 'Edit Transporter'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               _field(name, 'Name'),
//               _field(mobile, 'Mobile'),
//               _field(address, 'Address'),
//               _field(country, 'Country'),
//               _field(state, 'State'),
//               _field(city, 'City'),
//
//            //   _field(vehicle, 'Vehicle Type'),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 child: const Text('Save'),
//                 onPressed: () {
//                   if (!_formKey.currentState!.validate()) return;
//
//                   final body = {
//                     "transporter_name": name.text,
//                     "phone_number": mobile.text,
//                     "address": address.text,
//                     "country": country.text,
//                     "state": state.text,
//                     "city": city.text,
//
//                   //  "vehicleType": vehicle.text,
//                   };
//
//                   final notifier =
//                   ref.read(transporterListProvider.notifier);
//
//                   if (widget.transporter == null) {
//                     notifier.add(body);
//                   } else {
//                     notifier.update(widget.transporter!.id, body);
//                   }
//
//                   Navigator.pop(context);
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _field(TextEditingController c, String label) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextFormField(
//         controller: c,
//         decoration: InputDecoration(
//           labelText: label,
//           border: const OutlineInputBorder(),
//         ),
//         validator: (v) => v!.isEmpty ? 'Required' : null,
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/location_picker_widget.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class TransporterFormScreen extends ConsumerStatefulWidget {
  final TransporterModel? transporter;

  const TransporterFormScreen({super.key, this.transporter});

  @override
  ConsumerState<TransporterFormScreen> createState() =>
      _TransporterFormScreenState();
}

class _TransporterFormScreenState
    extends ConsumerState<TransporterFormScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameCtrl;
  late TextEditingController mobileCtrl;
  late TextEditingController addressCtrl;

  bool isSubmitting = false;

  String? country;
  String? stateName;
  String? city;

  @override
  void initState() {
    super.initState();

    final t = widget.transporter;

    nameCtrl = TextEditingController(text: t?.name ?? '');
    mobileCtrl = TextEditingController(text: t?.phone ?? '');
    addressCtrl = TextEditingController(text: t?.address ?? '');

    country = t?.country;
    stateName = t?.state;
    city = t?.city;
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    mobileCtrl.dispose();
    addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.transporter != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Transporter' : 'Add Transporter'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              _field(nameCtrl, 'Name'),
              _field(
                mobileCtrl,
                'Mobile',
                keyboardType: TextInputType.phone,
                isPhone: true,
              ),
              _field(addressCtrl, 'Address'),

              const SizedBox(height: 16),

              /// 🌍 Reusable Styled Location Picker
              StyledLocationPicker(
                initialCountry: country,
                initialState: stateName,
                initialCity: city,

                onSelected: (c, s, ci) {
                  country = c.name;
                  stateName = s.name;
                  city = ci.name;
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : _submit,
                  child: isSubmitting
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
      TextEditingController controller,
      String label, {
        TextInputType keyboardType =
            TextInputType.text,
        int maxLines = 1,
        bool isPhone = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,

        inputFormatters: isPhone
            ? [
          FilteringTextInputFormatter
              .digitsOnly,
          LengthLimitingTextInputFormatter(
            10,
          ),
        ]
            : [],

        validator: (v) {

          if (v == null || v.trim().isEmpty) {
            return '$label is required';
          }

          if (isPhone) {

            final phone = v.trim();

            if (!RegExp(r'^[0-9]{10}$')
                .hasMatch(phone)) {

              return 'Enter valid 10 digit mobile number';
            }
          }

          return null;
        },

        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    // if (country == null || stateName == null || city == null) {
    //   AppToast.error("Please select country, state and city");
    //   return;
    // }

    final selectedCountry =
        country ?? widget.transporter?.country;

    final selectedState =
        stateName ?? widget.transporter?.state;

    final selectedCity =
        city ?? widget.transporter?.city;

    if (selectedCountry == null ||
        selectedCountry.trim().isEmpty) {

      AppToast.error("Please select country");
      return;
    }

    if (selectedState == null ||
        selectedState.trim().isEmpty) {

      AppToast.error("Please select state");
      return;
    }

    if (selectedCity == null ||
        selectedCity.trim().isEmpty) {

      AppToast.error("Please select city");
      return;
    }

    setState(() => isSubmitting = true);

    try {
      final body = {
        "transporter_name": nameCtrl.text,
        "phone_number": mobileCtrl.text,
        "address": addressCtrl.text,
        "country": selectedCountry,
        "state": selectedState,
        "city": selectedCity,
      };

      final notifier =
      ref.read(transporterListProvider.notifier);

      if (widget.transporter == null) {
        await notifier.add(body);
      } else {
        await notifier.update(widget.transporter!.id, body);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      AppToast.error("Operation failed");
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }
}