import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/domain/models/champion_info.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import '../section_title.dart';

class StatisticsChampionContent extends StatelessWidget {
  const StatisticsChampionContent({super.key, required this.info});

  final ChampionInfo info;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Statistics'),
        SizedBox(height: 20.h),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatisticRow(
              label: 'Attack',
              value: info.attack,
              color: Colors.red,
            ),
            StatisticRow(label: 'Magic', value: info.magic, color: Colors.blue),
            StatisticRow(
              label: 'Defense',
              color: Colors.amber,
              value: info.defense,
            ),
          ],
        ),
      ],
    );
  }
}

class StatisticRow extends StatelessWidget {
  const StatisticRow({
    super.key,
    required this.value,
    required this.label,
    required this.color,
  });

  final int value;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: TweenAnimationWidget(
            direction: AnimationDirection.left,
            duration: const Duration(milliseconds: 350),
            child: Row(
              children: [
                Text(
                  "$label: \t\t",
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: FontFamilyApp.medium,
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),
                Flexible(
                  child: Text(
                    '$value',
                    style: const TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontFamily: FontFamilyApp.medium,
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: TweenAnimationWidget(
            direction: AnimationDirection.right,
            duration: const Duration(milliseconds: 350),
            child: SizedBox(
              width: 600,
              child: StatisticBar(color: color, value: value),
            ),
          ),
        ),
      ],
    );
  }
}

class StatisticBar extends StatelessWidget {
  const StatisticBar({super.key, required this.value, required this.color});
  final int value;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5,
      color: ColorsApp.secondaryColorDark,
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: (value / 10).clamp(0.0, 1.0),
        child: Container(color: color),
      ),
    );
  }
}
