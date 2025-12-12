import 'package:flutter/material.dart';
import 'package:practise_auth/core/routes/app_routes/app_routes.dart';
import 'package:practise_auth/core/routes/routes/routes.dart';

class DoctorApp extends StatelessWidget {
  const DoctorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: AppRoutes.onGenerateRoute ,
      initialRoute: Routes.introAuth ,
      theme: ThemeData(
        fontFamily: "Urbanist",
        colorScheme: ColorScheme.light(primary: const Color(0xff235DFF))
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
