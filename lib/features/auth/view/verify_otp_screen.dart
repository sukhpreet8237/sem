import 'package:flutter/material.dart';
import '../repository/auth_repository.dart';
import '../../../utils/app_toast.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String email;

  const VerifyOtpScreen({
    super.key,
    required this.email,
  });

  @override
  State<VerifyOtpScreen> createState() =>
      _VerifyOtpScreenState();
}

class _VerifyOtpScreenState
    extends State<VerifyOtpScreen> {
  final otpCtrl = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify OTP"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              controller: otpCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter OTP",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: loading
                    ? null
                    : () async {
                  setState(() {
                    loading = true;
                  });

                  final response =
                  await AuthRepository()
                      .verifyForgotPassword(
                    gmail: widget.email,
                    otp: otpCtrl.text.trim(),
                  );

                  setState(() {
                    loading = false;
                  });

                  if (response != null &&
                      response['success'] ==
                          true) {
                    AppToast.success(
                        "Password reset successful");

                    Navigator.popUntil(
                      context,
                          (route) => route.isFirst,
                    );
                  }
                },
                child: loading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text("Verify OTP"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}