import 'package:flutter/material.dart';

class CustomTextStyle extends StatelessWidget {
  final String text;
  const CustomTextStyle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}