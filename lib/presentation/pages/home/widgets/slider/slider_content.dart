import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lol_app/app/utils/layout.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/presentation/widgets/responsive_page_controller.dart';

import 'slider_card_content.dart';
import 'slider_empty_state.dart';

/// Carousel of champions. It moves by dragging, with the mouse wheel and with
/// the arrow keys, and Enter opens the current champion.
class SliderContent extends StatefulWidget {
  const SliderContent({
    super.key,
    required this.champions,
    required this.onOpen,
  });

  final List<ChampionSummary> champions;
  final ValueChanged<ChampionSummary> onOpen;

  @override
  State<SliderContent> createState() => _SliderContentState();
}

class _SliderContentState extends State<SliderContent>
    with ResponsivePageController, AutomaticKeepAliveClientMixin {
  static const _duration = Duration(milliseconds: 300);

  // Keeps the selected champion when the user changes tab and comes back.
  @override
  bool get wantKeepAlive => true;

  void _move(PageController pages, {required bool forward}) {
    forward
        ? pages.nextPage(duration: _duration, curve: Curves.easeOut)
        : pages.previousPage(duration: _duration, curve: Curves.easeOut);
  }

  void _handlePointerSignal(PointerSignalEvent event, PageController pages) {
    if (event is! PointerScrollEvent || event.scrollDelta.dy == 0) return;
    // A trackpad sends many events for one gesture: one card at a time.
    if (pages.position.isScrollingNotifier.value) return;
    _move(pages, forward: event.scrollDelta.dy > 0);
  }

  KeyEventResult _handleKey(
    FocusNode node,
    KeyEvent event,
    PageController pages,
  ) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowRight:
        _move(pages, forward: true);
      case LogicalKeyboardKey.arrowLeft:
        _move(pages, forward: false);
      // With the focus on the button of a card, Enter belongs to that button.
      case LogicalKeyboardKey.enter when node.hasPrimaryFocus:
        widget.onOpen(widget.champions[currentPage]);
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final champions = widget.champions;
    if (champions.isEmpty) return const SliderEmptyState();

    return LayoutBuilder(
      builder: (context, constraints) {
        final layout = CarouselLayout.champions(constraints.maxWidth);
        final controller = controllerFor(layout.viewportFraction);

        return Focus(
          autofocus: true,
          onKeyEvent: (node, event) => _handleKey(node, event, controller),
          child: Listener(
            onPointerSignal: (event) => _handlePointerSignal(event, controller),
            child: PageView.builder(
              key: ValueKey(layout.viewportFraction),
              controller: controller,
              physics: const BouncingScrollPhysics(),
              padEnds: layout.isCentered,
              itemCount: champions.length,
              onPageChanged: onPageChanged,
              itemBuilder:
                  (context, index) => SliderCard(
                    champion: champions[index],
                    isCurrent: currentPage == index,
                    layout: layout,
                    onOpen: () => widget.onOpen(champions[index]),
                  ),
            ),
          ),
        );
      },
    );
  }
}
