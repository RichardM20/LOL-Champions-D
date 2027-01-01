import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/difficulty.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

class ChampionNameContent extends StatelessWidget {
  const ChampionNameContent({
    super.key,
    required this.champion,
    required this.left,
  });

  final double left;

  final ChampionDetail champion;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 50,
      left: left,
      child: TweenAnimationWidget(
        direction: AnimationDirection.top,
        duration: const Duration(milliseconds: 350),
        child: Text.rich(
          style: const TextStyle(inherit: false, color: Colors.white),
          TextSpan(
            children: [
              TextSpan(
                text: '${champion.name}\n',
                style: const TextStyle(
                  height: 3.0,
                  fontSize: 30,
                  fontFamily: FontFamilyApp.bold,
                ),
              ),
              TextSpan(
                text: champion.tags.join(' '),
                style: const TextStyle(
                  fontSize: 15,
                  fontFamily: FontFamilyApp.medium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DifficultyIconContent extends StatelessWidget {
  const DifficultyIconContent({
    super.key,
    required this.rating,
    required this.right,
  });

  final double right;

  final int rating;

  @override
  Widget build(BuildContext context) {
    final difficulty = Difficulty.fromRating(rating);
    return Positioned(
      bottom: 50,
      right: right,
      child: TweenAnimationWidget(
        direction: AnimationDirection.top,
        duration: const Duration(milliseconds: 450),
        child: Column(
          children: [
            Row(
              children: [
                for (var index = 0; index < 3; index++)
                  Container(
                    height: 5,
                    width: 25,
                    margin: const EdgeInsets.only(right: 5),
                    color: difficulty.colorOfBar(index),
                  ),
              ],
            ),
            const Text(
              'Difficulty',
              style: TextStyle(
                height: 1.8,
                color: Colors.white,
                fontSize: 15,
                fontFamily: FontFamilyApp.bold,
              ),
            ),
            Text(
              difficulty.label,
              style: TextStyle(
                height: 1.3,
                color: Colors.grey.shade400,
                fontSize: 15,
                fontFamily: FontFamilyApp.medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
