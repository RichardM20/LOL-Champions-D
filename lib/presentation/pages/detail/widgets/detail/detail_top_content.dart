import 'package:flutter/material.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import 'package:lol_app/domain/models/champion_detail.dart';
import '../foreground_content.dart';
import '../icon_back_content.dart';
import 'detail_difficulty_content.dart';

class DetailTopContent extends StatelessWidget {
  const DetailTopContent({super.key, required this.champion});

  final ChampionDetail champion;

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
            height: 250,
            filterQuality: FilterQuality.high,
          ),
        ),
        const ForegroundBlackContent(),
        DifficultyIconContent(rating: champion.info.difficulty),
        ChampionNameContent(champion: champion),
        const IconBackContent(),
      ],
    );
  }
}
