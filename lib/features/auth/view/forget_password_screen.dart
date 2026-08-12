import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/verify_otp_screen.dart';

import '../repository/auth_repository.dart';
import '../../../utils/app_toast.dart';

class ForgotPasswordScreen
    extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen>
  createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends ConsumerState<ForgotPasswordScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Forgot Password",
          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            TextFormField(
              controller: emailCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: passCtrl,
              decoration: InputDecoration(
                labelText: "New Password",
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
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                  ),
                ),
                onPressed: loading
                    ? null
                    : () async {
                  setState(() {
                    loading = true;
                  });

                  final response =
                  await AuthRepository()
                      .forgotPassword(
                    gmail:
                    emailCtrl.text.trim(),
                    newPass:
                    passCtrl.text.trim(),
                  );

                  setState(() {
                    loading = false;
                  });

                  if (response != null &&
                      response['success'] ==
                          true) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            VerifyOtpScreen(
                              email: emailCtrl.text
                                  .trim(),
                            ),
                      ),
                    );
                  } else {
                    AppToast.error(
                        "Failed to send OTP");
                  }
                },
                child: loading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text(
                  "Send OTP",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}