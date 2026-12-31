import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';

class AbilityImage extends StatelessWidget {
  const AbilityImage({super.key, required this.imageUrl});

  static const double size = 60;

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: ColoredBox(
        color: ColorsApp.primaryColor,
        child: NetworkImageView(
          imageUrl: imageUrl,
          placeholderScale: 8,
          width: size,
          height: size,
        ),
      ),
    );
  }
}
