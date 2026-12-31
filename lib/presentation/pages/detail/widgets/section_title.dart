import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/font_app.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: FontFamilyApp.bold,
        fontSize: 15,
        color: Colors.white,
      ),
    );
  }
}
