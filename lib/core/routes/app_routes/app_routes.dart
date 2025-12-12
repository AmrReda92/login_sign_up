import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';
import 'package:practise_auth/auth/presentation/ui/intro_auth/intro_auth_screen.dart';
import 'package:practise_auth/auth/presentation/ui/login/cubit/login_cubit.dart';
import 'package:practise_auth/auth/presentation/ui/login/login_screen.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/cubit/register_cubit.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/sign_up_screen.dart';
import 'package:practise_auth/core/routes/routes/routes.dart';
import 'package:practise_auth/home/cubit/home_cubit.dart';
import 'package:practise_auth/home/home_screen.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case Routes.introAuth :
        return MaterialPageRoute(builder: (_) => const IntroAuthScreen());

      case Routes.loginScreen :
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => LoginCubit(),
              child:const LoginScreen(),
            ));

      case Routes.registerScreen :
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => RegisterCubit(),
              child: const SignUpScreen(),
            ));

      case Routes.homeScreen :
        final user = setting.arguments as UserModel;
        return MaterialPageRoute(builder: (_) =>
            BlocProvider(
              create: (context) => HomeCubit()..loadUserData(user),
              child: const HomeScreen(),
            ));
    }
    return null;
  }
}