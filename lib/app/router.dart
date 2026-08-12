// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// class AppRouter {
//   static final router = GoRouter(
//     initialLocation: '/',
//     routes: [
//       GoRoute(
//         path: '/',
//         builder: (context, state) => const Scaffold(
//           body: Center(
//             child: Text('SEMGROUP Home'),
//           ),
//         )
//       )
//     ]
//   );
// }

import 'package:go_router/go_router.dart';
import '../features/auth/view/signup_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/signup',
    routes: [
      GoRoute(
        path: '/signup',
        builder: (context, state) => SignupScreen(),
      ),
    ],
  );
}
