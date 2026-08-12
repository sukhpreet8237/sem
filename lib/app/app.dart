import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sem_group_new/theme/app_themes.dart';
import 'router.dart';


class SemGroupApp extends StatelessWidget {
  const SemGroupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375,812),
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'SEMGROUP',
          theme: AppTheme.lightTheme,
          routerConfig: AppRouter.router,
          builder: (context, child) {
            return SafeArea(
              top: false,
              bottom: true,
              child: child!,
            );
          },
        );
      },
    );
  }
}


