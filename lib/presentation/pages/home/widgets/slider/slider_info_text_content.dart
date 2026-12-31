import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/domain/models/champion_summary.dart';

class SliderTextBottomInfo extends StatelessWidget {
  const SliderTextBottomInfo({super.key, required this.champion});

  final ChampionSummary champion;

  @override
  Widget build(BuildContext context) {
    final tags = champion.tags.map((tag) => tag.name.toUpperCase());

    return Text.rich(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(inherit: false, color: Colors.black),
      TextSpan(
        children: [
          TextSpan(
            text: '${champion.name}\n',
            style: const TextStyle(
              fontFamily: FontFamilyApp.bold,
              fontSize: 20,
            ),
          ),
          TextSpan(
            text: tags.join(' - '),
            style: const TextStyle(
              height: 1.5,
              fontFamily: FontFamilyApp.medium,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
