import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/layout.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/presentation/widgets/responsive_page_controller.dart';

import 'carousel_skin_content.dart';
import 'carousel_skin_top_content.dart';
import 'dots_content.dart';

class DetailSkinSection extends StatefulWidget {
  const DetailSkinSection({super.key, required this.skins});

  final List<Skin> skins;

  @override
  State<DetailSkinSection> createState() => _DetailSkinSectionState();
}

class _DetailSkinSectionState extends State<DetailSkinSection>
    with ResponsivePageController {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final layout = CarouselLayout.skins(constraints.maxWidth);
        final controller = controllerFor(layout.viewportFraction);
        return Column(
          children: [
            SkinCarouselTopContent(
              pageController: controller,
              currentPage: currentPage,
              pageCount: widget.skins.length,
            ),
            const SizedBox(height: 20),
            CarouselSkinContent(
              key: ValueKey(layout.viewportFraction),
              skins: widget.skins,
              pageController: controller,
              layout: layout,
              onPageChanged: onPageChanged,
            ),
            const SizedBox(height: 10),
            DotsCarouselSkinContent(
              currentPage: currentPage,
              pageCount: widget.skins.length,
            ),
          ],
        );
      },
    );
  }
}
