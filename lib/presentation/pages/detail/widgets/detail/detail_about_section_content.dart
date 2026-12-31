import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import '../section_title.dart';

class DetailAboutContent extends StatelessWidget {
  const DetailAboutContent({super.key, required this.lore});

  final String lore;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('About'),
        SizedBox(height: 20.h),
        TweenAnimationWidget(
          direction: AnimationDirection.top,
          duration: const Duration(milliseconds: 350),
          child: Text(
            lore,
            style: const TextStyle(
              fontFamily: FontFamilyApp.medium,
              fontSize: 15,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
