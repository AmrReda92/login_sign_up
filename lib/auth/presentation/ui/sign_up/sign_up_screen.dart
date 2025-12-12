import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';
import 'package:practise_auth/auth/presentation/ui/login/login_screen.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/cubit/register_cubit.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/cubit/register_state.dart';
import 'package:practise_auth/core/app_style/app_style.dart';
import 'package:practise_auth/core/helpers/validat_service.dart';
import 'package:practise_auth/core/routes/routes/routes.dart';
import 'package:practise_auth/core/widgets/custom_elevated_button.dart';
import 'package:practise_auth/core/widgets/custom_show_dialogue.dart';
import 'package:practise_auth/core/widgets/custom_text_form_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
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
                        Text("Create A New Account",style: AppStyle.bold30,),
                        SizedBox(height: 1 ,),
                        Text("Register & Get The Best Air Travel Experience",style: AppStyle.medium16,),
                      ],
                    ),
                  )
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 23.0),
              child: BlocConsumer<RegisterCubit, RegisterState>(
                buildWhen: (previous,current)=> (current is! RegisterError),
                listener: (context, state) {
                  if(state is RegisterLoading){
                    CustomshowLoadingDialog(context);
                  }

                  if(state is RegisterSuccess){
                    Navigator.pop(context);
                    Navigator.pushNamedAndRemoveUntil(context, Routes.homeScreen,arguments: state.user, (e)=>false);

                  }

                  if(state is RegisterError){
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                           backgroundColor: Colors.red,
                            content: Text("Error Ocurred")
                        )
                    );

                  }

                },
                builder: (context, state) {
                  return Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24,),

                        Text("User Name",style: AppStyle.bold24,),
                        CustomTextFormField(
                          controller: nameController,
                          validator: ValidatorService.validateName,
                          prefixIcon: Icon(Icons.person),
                          hintText: "Enter your name",
                        ),

                        SizedBox(height: 21,),

                        Text("Email",style: AppStyle.bold24,),
                        CustomTextFormField(
                          controller: emailController,
                          validator: ValidatorService.validateEmail,
                          prefixIcon: Icon(Icons.email),
                          hintText: "Enter your email",
                          keyboardType: TextInputType.emailAddress,
                        ),

                        SizedBox(height: 21,),

                        Text("Phone Number",style: AppStyle.bold24,),
                        CustomTextFormField(
                          controller: phoneController,
                          validator: ValidatorService.validatePhoneNumber,
                          prefixIcon: Icon(Icons.phone),
                          hintText: "Enter your number",
                          keyboardType: TextInputType.phone,

                        ),
                        SizedBox(height: 21,),

                        Text("Password",style: AppStyle.bold24,),
                        CustomTextFormField(
                          controller: passwordController,
                          validator: ValidatorService.validatePassword,
                          isPassword: true,
                          prefixIcon:  Icon(Icons.lock),
                          hintText: "Enter your password",
                          keyboardType: TextInputType.visiblePassword,
                        ),
                        SizedBox(height: 50,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("You have an account? ",style:AppStyle.medium14,),
                            GestureDetector(
                                onTap: (){
                                 Navigator.pushNamed(context, Routes.loginScreen);
                                },
                                child: Text("Login Now",style:AppStyle.medium14.copyWith(color: Color(0xff326BDF)))),
                          ],
                        ),
                        SizedBox(height: 30,),
                        CustomElevatedButton(
                          onPressed: ()
                          {
                            if(formKey.currentState!.validate()){
                              context.read<RegisterCubit>().register(userModel:
                              UserModel(
                                  name: nameController.text.trim(),
                                  phone: phoneController.text.trim(),
                                  email:emailController.text.trim() ,
                                  password: passwordController.text.trim(),
                              ),
                              );
                            }
                          },
                          title: Text("Proceed",style: AppStyle.bold16,),
                        )


                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),

    );
  }
}
