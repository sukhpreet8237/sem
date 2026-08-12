// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group/features/auth/view/signup_screen.dart';
// import '../../../shared/widgets/custom_textfield.dart';
// import '../../../shared/widgets/custom_button.dart';
//
// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Login"),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const SizedBox(height: 40),
//
//                 /// EMAIL
//                 CustomTextfield(
//                   label: "Email",
//                   controller: emailController,
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (v) =>
//                   v!.contains("@") ? null : "Enter valid email",
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 /// PASSWORD
//                 CustomTextfield(
//                   label: "Password",
//                   controller: passwordController,
//                   obscure: true,
//                   validator: (v) =>
//                   v!.length < 8 ? "Minimum 8 characters" : null,
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 /// LOGIN BUTTON
//                 CustomButton(
//                   text: "Login",
//                   loading: isLoading,
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       // API call will come later
//                       debugPrint("Email: ${emailController.text}");
//                       debugPrint("Password: ${passwordController.text}");
//                     }
//                   },
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 /// SIGNUP NAVIGATION
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const SignupScreen(),
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Sign Up",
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
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/dashboard_screen.dart';
import 'package:sem_group_new/features/auth/view/forget_password_screen.dart';
import 'package:sem_group_new/features/auth/view/signup_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/login_viewmodel.dart';
import '../../../shared/widgets/custom_textfield.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/app_logo.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override

  void initState() {
    super.initState();

    _loadRememberedUser();
  }

  Future<void> _loadRememberedUser() async {
    final data = await ref
        .read(loginProvider.notifier)
        .getRememberedUser();

    if (data["remember"] == true) {
      emailController.text = data["email"];
      passwordController.text = data["password"];

      ref
          .read(loginProvider.notifier)
          .toggleRemember(true);
    }
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   // final loading = ref.watch(loginProvider);
    final authState = ref.watch(loginProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 40),

                const AppLogo(),

                const SizedBox(height: 40),

                CustomTextfield(
                  label: "Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return "Email is required";
                    }
                    if (!v.contains("@")) {
                      return "Enter valid email";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // CustomTextfield(
                //   label: "Password",
                //   controller: passwordController,
                //   obscure: true,
                //   validator: (v) {
                //     if (v == null || v.isEmpty) {
                //       return "Password is required";
                //     }
                //     if (v.length < 8) {
                //       return "Minimum 8 characters";
                //     }
                //     return null;
                //   },
                // ),

                CustomTextfield(
                  label: "Password",
                  controller: passwordController,
                  obscure: authState.obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      authState.obscurePassword
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      ref
                          .read(loginProvider.notifier)
                          .togglePassword();
                    },
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return "Password is required";
                    }

                    if (v.length < 8) {
                      return "Minimum 8 characters";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Transform.scale(
                      scale: 0.9,
                      child: Checkbox(
                        value: authState.rememberMe,
                        activeColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (v) {
                          ref.read(loginProvider.notifier).toggleRemember(v ?? false);
                        },
                      ),
                    ),

                    const Text(
                      "Remember Me",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const Spacer(),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const ForgotPasswordScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                CustomButton(
                  text: "Login",
                  loading: authState.loading,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final response = await ref
                            .read(loginProvider.notifier).login(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );

                        // ScaffoldMessenger.of(context).showSnackBar(
                        //   SnackBar(
                        //     content: Text(
                        //       response?["message"] ?? "Login successful",
                        //     ),
                        //   ),
                        // );
                        if (response && context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const DashboardScreen(),
                            ),
                          );
                          // ✅ TODO: Navigate to Home screen
                          // Navigator.pushReplacement(...);
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString())),
                        );
                      }
                    }
                  },
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignupScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign Up",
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
