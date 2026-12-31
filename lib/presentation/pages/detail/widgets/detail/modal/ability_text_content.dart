import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/font_app.dart';

/// Text of an ability with a highlighted [title] before it.
class AbilityText extends StatelessWidget {
  const AbilityText({super.key, required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      style: const TextStyle(inherit: false, color: Colors.white, fontSize: 15),
      TextSpan(
        children: [
          TextSpan(
            text: title,
            style: const TextStyle(fontFamily: FontFamilyApp.bold),
          ),
          TextSpan(
            text: text,
            style: const TextStyle(fontFamily: FontFamilyApp.medium),
          ),
        ],
      ),
    );
  }
}
