import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practise_auth/auth/presentation/ui/login/login_screen.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/sign_up_screen.dart';
import 'package:practise_auth/core/app_style/app_style.dart';
import 'package:practise_auth/core/routes/routes/routes.dart';
import 'package:practise_auth/core/widgets/custom_elevated_button.dart';

class IntroAuthScreen extends StatelessWidget {
  const IntroAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          spacing: 28,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset("assets/icons/person_logo.svg"),
            CustomElevatedButton(
                title: Text("Login",style: AppStyle.bold22),
                onPressed: (){
                 Navigator.pushNamed(context, Routes.loginScreen);
              },

            ),

            CustomElevatedButton(
                title: Text("Register",style :AppStyle.bold22 ),
                onPressed: (){
                Navigator.pushNamed(context, Routes.registerScreen);
                },

            ),

          ],
        ),
      ),
    );
  }
}
