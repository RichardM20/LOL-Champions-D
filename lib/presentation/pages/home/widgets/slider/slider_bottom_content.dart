import 'package:flutter/material.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/presentation/widgets/custom_button.dart';

import 'slider_info_text_content.dart';

class SliderBottomContent extends StatelessWidget {
  const SliderBottomContent({
    super.key,
    required this.champion,
    required this.onOpen,
  });

  final ChampionSummary champion;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            bottom: 0,
            right: 0,
            child: CornerButton(label: 'Open ${champion.name}', onTap: onOpen),
          ),
          Positioned(
            top: 22,
            left: 20,
            right: 70,
            child: SliderTextBottomInfo(champion: champion),
          ),
        ],
      ),
    );
  }
}
