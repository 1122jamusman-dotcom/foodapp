import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final Color buttonColor;
  final String buttonText;
  final Function()? buttonTap;
  const Mybutton({
    super.key,
    required this.buttonColor,
    required this.buttonText,
    required this.buttonTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: buttonTap,
      child: Container(
        height: 70,
        width: 200,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
