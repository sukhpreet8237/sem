// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/view/login_screen.dart';
// import 'package:sem_group_new/features/auth/view/otpscreen.dart';
// import '../viewmodel/signup_viewmodel.dart';
// import '../../../shared/widgets/custom_textfield.dart';
// import '../../../shared/widgets/custom_button.dart';
// import '../../../core/constants/app_constants.dart';
//
// class SignupScreen extends ConsumerStatefulWidget {
//   const SignupScreen({super.key});
//
//   @override
//   ConsumerState<SignupScreen> createState() => _SignupScreenState();
// }
//
// class _SignupScreenState extends ConsumerState<SignupScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   final fullName = TextEditingController();
//   final email = TextEditingController();
//   final password = TextEditingController();
//   final mobile = TextEditingController();
//   final address = TextEditingController();
//
//   String selectedState = AppConstants.states.first;
//   String selectedCity = AppConstants.cities[AppConstants.states.first]!.first;
//   String selectedRole = AppConstants.roles.first;
//   String selectedGender = AppConstants.genders[1];
//
//   // 🎨 CLEAN BLUE DROPDOWN - EXACTLY LIKE YOUR REFERENCE IMAGE
//   Widget _buildCleanDropdown({
//     required String label,
//     required String value,
//     required List<String> items,
//     required Function(String?) onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//             color: Colors.grey.shade700,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: Colors.blue.shade400,
//               width: 2,
//             ),
//           ),
//           child: DropdownButtonFormField<String>(
//             value: value,
//             isExpanded: true,
//             decoration: const InputDecoration(
//               contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               border: InputBorder.none,
//             ),
//             hint: Text(
//               'Select',
//               style: TextStyle(
//                 color: Colors.grey.shade400,
//                 fontSize: 15,
//               ),
//             ),
//             icon: Icon(
//               Icons.keyboard_arrow_down,
//               color: Colors.grey.shade600,
//               size: 24,
//             ),
//             dropdownColor: Colors.white,
//             style: const TextStyle(
//               fontSize: 15,
//               color: Colors.black87,
//               fontWeight: FontWeight.w500,
//             ),
//             items: items.map((e) {
//               return DropdownMenuItem(
//                 value: e,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     border: Border(
//                       bottom: BorderSide(
//                         color: Colors.grey.shade200,
//                         width: 1,
//                       ),
//                     ),
//                   ),
//                   child: Text(e),
//                 ),
//               );
//             }).toList(),
//             onChanged: onChanged,
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final loading = ref.watch(signupProvider);
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         title: const Text(
//           "Create Account",
//           style: TextStyle(
//             color: Colors.black87,
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 CustomTextfield(
//                   label: "Full Name",
//                   controller: fullName,
//                   validator: (v) => v!.isEmpty ? "Required" : null,
//                 ),
//                 const SizedBox(height: 16),
//
//                 CustomTextfield(
//                   label: "Email",
//                   controller: email,
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (v) => v!.contains("@") ? null : "Invalid email",
//                 ),
//                 const SizedBox(height: 16),
//
//                 CustomTextfield(
//                   label: "Password",
//                   controller: password,
//                   obscure: true,
//                   validator: (v) => v!.length < AppConstants.minPasswordLength
//                       ? "Minimum 8 characters"
//                       : null,
//                 ),
//                 const SizedBox(height: 16),
//
//                 CustomTextfield(
//                   label: "Mobile Number",
//                   controller: mobile,
//                   keyboardType: TextInputType.phone,
//                   validator: (v) => v!.length == AppConstants.mobileLength
//                       ? null
//                       : "Invalid number",
//                 ),
//                 const SizedBox(height: 16),
//
//                 CustomTextfield(
//                   label: "Country",
//                   controller: TextEditingController(text: AppConstants.countryIndia),
//                   enabled: false,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _buildCleanDropdown(
//                   label: "State",
//                   value: selectedState,
//                   items: AppConstants.states,
//                   onChanged: (v) {
//                     setState(() {
//                       selectedState = v!;
//                       selectedCity = AppConstants.cities[v]!.first;
//                     });
//                   },
//                 ),
//                 const SizedBox(height: 16),
//
//                 _buildCleanDropdown(
//                   label: "City",
//                   value: selectedCity,
//                   items: AppConstants.cities[selectedState]!,
//                   onChanged: (v) => setState(() => selectedCity = v!),
//                 ),
//                 const SizedBox(height: 16),
//
//                 CustomTextfield(
//                   label: "Address",
//                   controller: address,
//                   validator: (v) => v!.isEmpty ? "Required" : null,
//                 ),
//                 const SizedBox(height: 16),
//
//                 _buildCleanDropdown(
//                   label: "Role",
//                   value: selectedRole,
//                   items: AppConstants.roles,
//                   onChanged: (v) => setState(() => selectedRole = v!),
//                 ),
//                 const SizedBox(height: 16),
//
//                 _buildCleanDropdown(
//                   label: "Gender",
//                   value: selectedGender,
//                   items: AppConstants.genders,
//                   onChanged: (v) => setState(() => selectedGender = v!),
//                 ),
//                 const SizedBox(height: 26),
//
//                 CustomButton(
//                   text: "Generate OTP",
//                   loading: loading,
//                   onPressed: () async {
//                     if (_formKey.currentState!.validate()) {
//                       final success = await ref.read(signupProvider.notifier).signup({
//                         "full_name": fullName.text,
//                         "gmail": email.text,
//                         "mobile_number": mobile.text,
//                         "city": selectedCity,
//                         "state": selectedState,
//                         "country": AppConstants.countryIndia,
//                         "password": password.text,
//                         "role": selectedRole,
//                         "gender": selectedGender,
//                         "address": address.text,
//                       });
//
//                       if (success && mounted) {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const OtpScreen(),
//                           ),
//                         );
//                       }
//                     }
//                   },
//                 ),
//                 const SizedBox(height: 20),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Already have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const LoginScreen(),
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Login",
//                         style: TextStyle(
//                           color: Colors.teal,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/login_screen.dart';
import 'package:sem_group_new/features/auth/view/otpscreen.dart';
import '../viewmodel/signup_viewmodel.dart';
import '../../../shared/widgets/custom_textfield.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/app_dropdown.dart';
import '../../../core/constants/app_constants.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final mobile = TextEditingController();
  final address = TextEditingController();

  String selectedState = AppConstants.states.first;
  String selectedCity = AppConstants.cities[AppConstants.states.first]!.first;
  String selectedRole = AppConstants.roles.first;
  String selectedGender = AppConstants.genders[1];

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(signupProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextfield(
                  label: "Full Name",
                  controller: fullName,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                const SizedBox(height: 14),

                CustomTextfield(
                  label: "Email",
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                  v!.contains("@") ? null : "Invalid email",
                ),
                const SizedBox(height: 14),

                CustomTextfield(
                  label: "Password",
                  controller: password,
                  obscure: true,
                  validator: (v) => v!.length <
                      AppConstants.minPasswordLength
                      ? "Minimum 8 characters"
                      : null,
                ),
                const SizedBox(height: 14),

                CustomTextfield(
                  label: "Mobile Number",
                  controller: mobile,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (v) => v!.length ==
                      AppConstants.mobileLength
                      ? null
                      : "Invalid number",
                ),
                const SizedBox(height: 14),

                CustomTextfield(
                  label: "Country",
                  controller: TextEditingController(text: AppConstants.countryIndia),
                  enabled: false,
               //   fillColor: Colors.grey.shade100,
                ),
                const SizedBox(height: 14),

                AppDropdown<String>(
                  label: "State",
                  value: selectedState,
                  items: AppConstants.states,
                  itemLabel: (v) => v,
                  onChanged: (v) {
                    setState(() {
                      selectedState = v!;
                      selectedCity = AppConstants.cities[v]!.first;
                    });
                  },
                ),
                const SizedBox(height: 14),
                AppDropdown<String>(
                  label: "City",
                  value: selectedCity,
                  items: AppConstants.cities[selectedState]!,
                  itemLabel: (v) => v,
                  onChanged: (v) => setState(() => selectedCity = v!),
                ),
                const SizedBox(height: 14),
               CustomTextfield(
            label: "Address",
            controller: address,
            validator: (v) => v!.isEmpty ? "Required" : null,
          ),
                const SizedBox(height: 14),
                AppDropdown<String>(
                  label: "Role",
                  value: selectedRole,
                  items: AppConstants.roles,
                  itemLabel: (v) => v,
                  onChanged: (v) => setState(() => selectedRole = v!),
                ),

                const SizedBox(height: 14),
                AppDropdown<String>(
                  label: "Gender",
                  value: selectedGender,
                  items: AppConstants.genders,
                  itemLabel: (v) => v,
                  onChanged: (v) => setState(() => selectedGender = v!),
                ),
                // CustomTextfield(
                //   label: "Country",
                //   controller: TextEditingController(
                //       text: AppConstants.countryIndia),
                //   enabled: false,
                // ),
                // const SizedBox(height: 14),
                //
                // DropdownButtonFormField(
                //   value: selectedState,
                //   items: AppConstants.states
                //       .map((e) =>
                //       DropdownMenuItem(value: e, child: Text(e)))
                //       .toList(),
                //   onChanged: (v) {
                //     setState(() {
                //       selectedState = v!;
                //       selectedCity =
                //           AppConstants.cities[v]!.first;
                //     });
                //   },
                //   decoration: const InputDecoration(labelText: "State"),
                // ),
                // const SizedBox(height: 14),
                //
                // DropdownButtonFormField(
                //   value: selectedCity,
                //   items: AppConstants.cities[selectedState]!
                //       .map((e) =>
                //       DropdownMenuItem(value: e, child: Text(e)))
                //       .toList(),
                //   onChanged: (v) => setState(() => selectedCity = v!),
                //   decoration: const InputDecoration(labelText: "City"),
                // ),
                // const SizedBox(height: 14),
                //
                // CustomTextfield(
                //   label: "Address",
                //   controller: address,
                //   validator: (v) => v!.isEmpty ? "Required" : null,
                // ),
                //
                //
                //
                // const SizedBox(height: 14),
                //
                // DropdownButtonFormField(
                //   value: selectedRole,
                //   items: AppConstants.roles
                //       .map((e) =>
                //       DropdownMenuItem(value: e, child: Text(e)))
                //       .toList(),
                //   onChanged: (v) => setState(() => selectedRole = v!),
                //   decoration: const InputDecoration(labelText: "Role"),
                // ),
                // const SizedBox(height: 14),
                //
                // DropdownButtonFormField(
                //   value: selectedGender,
                //   items: AppConstants.genders
                //       .map((e) =>
                //       DropdownMenuItem(value: e, child: Text(e)))
                //       .toList(),
                //   onChanged: (v) =>
                //       setState(() => selectedGender = v!),
                //   decoration: const InputDecoration(labelText: "Gender"),
                // ),
                const SizedBox(height: 26),

                CustomButton(
                    text: "Generate OTP",
                    loading: loading,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {

                        // ✅ Call signup and get result (true/false)
                        final success = await ref.read(signupProvider.notifier).signup({
                          "full_name": fullName.text,
                          "gmail": email.text,
                          "mobile_number": mobile.text,
                          "city": selectedCity,
                          "state": selectedState,
                          "country": AppConstants.countryIndia,
                          "password": password.text,
                          "role": selectedRole,
                          "gender": selectedGender,
                          "address": address.text,
                        });

                        // ✅ Only navigate if signup succeeded
                        if (success && mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OtpScreen(gmail: email.text),
                            ),
                          );
                        }
                        // If signup failed (no internet, etc.), do nothing
                        // Toast is already shown by ApiClient
                      }
                    }
                ),

                const SizedBox(height: 20),

                /// 🔥 LOGIN OPTION (FIXED & VISIBLE)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
