import 'package:flutter/widgets.dart';
import 'package:lol_app/app/utils/layout.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';

import 'slider_bottom_content.dart';

class SliderCard extends StatelessWidget {
  const SliderCard({
    super.key,
    required this.champion,
    required this.isCurrent,
    required this.layout,
    required this.onOpen,
  });

  final ChampionSummary champion;
  final bool isCurrent;
  final CarouselLayout layout;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isCurrent ? 1 : layout.inactiveScale,
      curve: Curves.decelerate,
      duration: const Duration(milliseconds: 250),
      child: Center(
        // The corner button is the one that the keyboard reaches.
        child: GestureDetector(
          onTap: onOpen,
          excludeFromSemantics: true,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              width: layout.cardWidth,
              height: layout.cardHeight,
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
                          child: SliderBottomContent(
                            champion: champion,
                            onOpen: onOpen,
                          ),
                        ),
                      ],
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
