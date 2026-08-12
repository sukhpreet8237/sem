// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/view/login_screen.dart';
// import '../../../shared/widgets/custom_button.dart';
// import '../../../shared/widgets/custom_textfield.dart';
// import '../viewmodel/otp_viewmodel.dart';
//
// class OtpScreen extends ConsumerWidget {
//   const OtpScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final otp = TextEditingController();
//     final loading = ref.watch(otpProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Verify OTP")),
//       body: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             CustomTextfield(
//               label: "Enter OTP",
//               controller: otp,
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 24),
//
//             CustomButton(
//               text: "Verify",
//               loading: loading,
//               onPressed: () async {
//                 if (otp.text.length != 6) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Enter valid 6 digit OTP")),
//                   );
//                   return;
//                 }
//
//                 // ✅ Call verifyOtp and check the result
//                 final success = await ref.read(otpProvider.notifier).verifyOtp(otp.text);
//
//                 // ✅ Only navigate if OTP was verified successfully
//                 if (success && context.mounted) {
//                   Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const LoginScreen(),
//                     ),
//                         (route) => false,
//                   );
//                 }
//                 // If verification failed, toast is already shown by ApiClient
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }








import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
import 'package:sem_group_new/features/auth/view/dashboard_screen.dart';
import 'package:sem_group_new/features/auth/view/login_screen.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_textfield.dart';
import '../viewmodel/otp_viewmodel.dart';

class OtpScreen extends ConsumerWidget {
  final String gmail; // ← now required, typed

  const OtpScreen({super.key, required this.gmail});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otp = TextEditingController();
    final loading = ref.watch(otpProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CustomTextfield(
              label: "Enter OTP",
              controller: otp,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: "Verify",
              loading: loading,
              onPressed: () async {
                if (otp.text.length != 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Enter valid 6 digit OTP")),
                  );
                  return;
                }

                final success = await ref.read(otpProvider.notifier).verifyOtp(otp: otp.text, gmail: gmail); // ← pass gmail


                if (success && context.mounted) {

                  ref.invalidate(supervisorListProvider);

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardScreen(),
                    ),
                        (route) => false,
                  );
                }


                // if (success && context.mounted) {
                //   Navigator.pushAndRemoveUntil(
                //     context,
                //     MaterialPageRoute(
                //         builder: (_) => const DashboardScreen()),
                //         (route) => false,
                //   );
                // }
              },
            ),
          ],
        ),
      ),
    );
  }
}