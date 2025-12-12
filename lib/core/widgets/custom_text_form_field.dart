import 'package:flutter/material.dart';
import 'package:practise_auth/core/app_color/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  final String hintText;
  final Widget? prefixIcon;
  final TextInputType? keyboardType ;
  final TextEditingController? controller;
  final bool isPassword ;
  final String? Function(String?)? validator ;
  const CustomTextFormField({super.key, required this.hintText, this.keyboardType, this.controller, this.prefixIcon, this.isPassword=false, this.validator});

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator ,
      obscureText: widget.isPassword && obscureText,
      controller: widget.controller ,
      keyboardType: widget.keyboardType ,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword ? InkWell(
            onTap: (){
              setState(() {
                obscureText= !obscureText;
              });
            },
            child:Icon(obscureText? Icons.visibility_off :Icons.visibility)):null
          ,
        prefixIcon: widget.prefixIcon ,
        prefixIconColor: AppColors.formFieldHintStyle,
        filled: true,
        fillColor: AppColors.formFieldBackground,
        hintText: widget.hintText ,
        hintStyle: TextStyle(
          color: AppColors.formFieldHintStyle
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.formFieldBackground
          ),
            borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary
          )
        )
      ),

    );
  }
}
