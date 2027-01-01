import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';

/// Network image with a loading animation and an icon if it cannot be loaded.
class NetworkImageView extends StatelessWidget {
  const NetworkImageView({
    super.key,
    required this.imageUrl,
    this.placeholderScale = 2,
    this.width = double.infinity,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.medium,
  });

  final String imageUrl;
  final double placeholderScale;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final FilterQuality filterQuality;

  @override
  Widget build(BuildContext context) {
    return FadeInImage.assetNetwork(
      placeholder: 'assets/img/circle-loading.gif',
      placeholderFit: BoxFit.scaleDown,
      placeholderScale: placeholderScale,
      image: imageUrl,
      fit: fit,
      alignment: alignment,
      width: width,
      height: height,
      filterQuality: filterQuality,
      imageErrorBuilder:
          (context, error, stackTrace) => Container(
            width: width,
            height: height,
            color: ColorsApp.secondaryColorDark,
            alignment: Alignment.center,
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: Colors.white54,
            ),
          ),
    );
  }
}
