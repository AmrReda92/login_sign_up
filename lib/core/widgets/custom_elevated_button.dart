import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final Widget title ;
  final void Function()? onPressed;
  const CustomElevatedButton({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
       minimumSize: Size(double.infinity, 50)
      ),
        onPressed: onPressed,
        child: title
    );
  }
}
