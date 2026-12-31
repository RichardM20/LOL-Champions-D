import 'package:flutter/widgets.dart';
import 'package:lol_app/app/utils/breakpoint.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';

import 'slider_bottom_content.dart';

class SliderCard extends StatelessWidget {
  const SliderCard({
    super.key,
    required this.champion,
    required this.scale,
    required this.config,
  });

  static const double _maxHeight = 450;

  final ChampionSummary champion;
  final double scale;
  final BreakpointConfig config;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      curve: Curves.decelerate,
      duration: const Duration(milliseconds: 250),
      child: Center(
        child: Container(
          width: config.cardWidth,
          height: _maxHeight,
          margin: EdgeInsets.symmetric(horizontal: config.margin),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: LayoutBuilder(
            builder:
                (context, constraints) => Column(
                  children: [
                    Expanded(
                      child: NetworkImageView(
                        imageUrl: champion.imageUrl,
                        placeholderScale: 1.5,
                      ),
                    ),
                    SizedBox(
                      // A quarter of the card, but never less than its text.
                      height: (constraints.maxHeight / 4).clamp(80, 120),
                      child: SliderBottomContent(champion: champion),
                    ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
