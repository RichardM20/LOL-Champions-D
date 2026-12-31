import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/responsive.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/presentation/widgets/responsive_page_controller.dart';

import 'slider_card_content.dart';
import 'slider_empty_state.dart';

class SliderContent extends StatefulWidget {
  const SliderContent({super.key, required this.champions});

  final List<ChampionSummary> champions;

  @override
  State<SliderContent> createState() => _SliderContentState();
}

class _SliderContentState extends State<SliderContent>
    with ResponsivePageController, AutomaticKeepAliveClientMixin {
  static const _duration = Duration(milliseconds: 300);

  // Keeps the selected champion when the user changes tab and comes back.
  @override
  bool get wantKeepAlive => true;

  void _handlePointerSignal(PointerSignalEvent event, PageController pages) {
    if (event is! PointerScrollEvent) return;
    if (event.scrollDelta.dy > 0) {
      pages.nextPage(duration: _duration, curve: Curves.easeOut);
    } else if (event.scrollDelta.dy < 0) {
      pages.previousPage(duration: _duration, curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.champions.isEmpty) return const SliderEmptyState();

    return LayoutBuilder(
      builder: (context, constraints) {
        final config = ResponsiveUtils.getConfig(constraints.maxWidth);
        final controller = controllerFor(config.viewport);

        return Listener(
          onPointerSignal: (event) => _handlePointerSignal(event, controller),
          child: PageView.builder(
            key: ValueKey(config.viewport),
            controller: controller,
            physics: const BouncingScrollPhysics(),
            padEnds: constraints.maxWidth < 600,
            itemCount: widget.champions.length,
            onPageChanged: onPageChanged,
            itemBuilder:
                (context, index) => SliderCard(
                  champion: widget.champions[index],
                  scale: currentPage == index ? 1 : config.scale,
                  config: config,
                ),
          ),
        );
      },
    );
  }
}
