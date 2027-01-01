import 'package:flutter/material.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/app/utils/layout.dart';
import '../foreground_content.dart';
import '../icon_back_content.dart';
import 'detail_difficulty_content.dart';

class DetailTopContent extends StatelessWidget {
  const DetailTopContent({
    super.key,
    required this.champion,
    required this.layout,
  });

  final ChampionDetail champion;
  final DetailLayout layout;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TweenAnimationWidget(
          direction: AnimationDirection.top,
          duration: const Duration(milliseconds: 350),
          child: NetworkImageView(
            imageUrl: champion.imageUrl,
            placeholderScale: 5,
            height: layout.headerHeight,
            // Wide headers crop the art, and the faces are in its upper half.
            alignment: const Alignment(0, -0.6),
            filterQuality: FilterQuality.high,
          ),
        ),
        ForegroundBlackContent(height: layout.headerHeight),
        DifficultyIconContent(
          right: layout.sidePadding - 5,
          rating: champion.info.difficulty,
        ),
        ChampionNameContent(left: layout.sidePadding - 5, champion: champion),
        // In line with the name of the champion.
        IconBackContent(left: layout.sidePadding - 20),
      ],
    );
  }
}
