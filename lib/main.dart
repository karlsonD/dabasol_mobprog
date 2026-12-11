import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LebronBookApp());
}

class LebronBookApp extends StatelessWidget {
  const LebronBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: APP_NAME,
          theme: ThemeData(
            primaryColor: APP_PRIMARY,
            colorScheme: ColorScheme.fromSeed(seedColor: APP_PRIMARY),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}