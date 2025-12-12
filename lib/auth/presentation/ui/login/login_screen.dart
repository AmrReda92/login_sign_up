import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';
import 'package:practise_auth/auth/presentation/ui/login/cubit/login_cubit.dart';
import 'package:practise_auth/core/helpers/validat_service.dart';
import 'package:practise_auth/core/routes/routes/routes.dart';
import 'package:practise_auth/core/widgets/custom_show_dialogue.dart';

import '../../../../core/app_style/app_style.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 259,
              color: Theme.of(context).colorScheme.primary,
              width: double.infinity,
              child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 23.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(onPressed: (){
                          Navigator.pop(context);
                        }, icon: Icon(Icons.arrow_back)
                        ),
                        SizedBox(height: 60,),
                        Text("Welcome",style: AppStyle.bold30,),
                        SizedBox(height: 1 ,),
                        Text("Let’s Get You Started With [App Name]",style: AppStyle.medium16,),
                      ],
                    ),
                  )
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 23.0),
              child: Form(
                key: formKey,
                child: BlocConsumer<LoginCubit, LoginState>(
                     listener: (context, state) {
                     if(state is LoginLoading){
                       CustomshowLoadingDialog(context);
                     }

                     if(state is LoginSuccess){
                       Navigator.pop(context);
                       Navigator.pushNamedAndRemoveUntil(context, Routes.homeScreen,arguments: state.user ,(e)=>false);
                     }

                     if(state is LoginError){
                       Navigator.pop(context);
                       ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                             backgroundColor: Colors.red,
                               content: Text("Error ocuured"))
                       );
                     }

                     },
                     builder: (context, state) {
                      return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24,),
                    
                    Text("Email",style: AppStyle.bold24,),
                    CustomTextFormField(
                      controller: emailController,
                      validator: ValidatorService.validateEmail,
                      prefixIcon: Icon(Icons.email),
                      hintText: "Enter your email",
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 21,),
                    
                    Text("Password",style: AppStyle.bold24,),
                    CustomTextFormField(
                      controller: passwordController,
                      validator: ValidatorService.validatePassword,
                      prefixIcon: Icon(Icons.lock),
                      isPassword: true,
                      hintText: "Enter your password",
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 50,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account? ",style:AppStyle.medium14,),
                        GestureDetector(
                            onTap: (){
                              Navigator.pushNamed(context, Routes.registerScreen);
                            },
                            child: Text("Register Now",style:AppStyle.medium14.copyWith(color: Color(0xff326BDF)))),
                      ],
                    ),
                    SizedBox(height: 30,),
                    CustomElevatedButton(
                      onPressed: (){
                        if(formKey.currentState!.validate()){
                          context.read<LoginCubit>().login(userModel:
                          UserModel(
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                              )
                          );
                        }
                      },
                      title: Text("Login",style: AppStyle.bold16,),
                    )
                
                
                  ],
                );
  },
),
              ),
            )
          ],
        ),
      ),

    );
  }
}
