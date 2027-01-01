import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lol_app/app/utils/layout.dart';

void main() {
  test('champion cards fit in their place at every width', () {
    for (var width = 320.0; width <= 3840; width += 10) {
      final layout = CarouselLayout.champions(width);
      final slot = width * layout.viewportFraction;
      expect(layout.cardWidth, lessThanOrEqualTo(slot), reason: '$width');
      expect(layout.cardWidth, inInclusiveRange(260, 340), reason: '$width');
      // The gap between cards stays even instead of growing with the screen.
      if (!layout.isCentered) {
        expect(slot - layout.cardWidth, lessThan(90), reason: '$width');
      }
    }
  });

  test('skins show more cards on wider screens', () {
    expect(CarouselLayout.skins(320).isCentered, isTrue);
    expect(CarouselLayout.skins(750).visibleCards, 2);
    expect(CarouselLayout.skins(1160).visibleCards, 3);
  });

  test('the detail page limits the width of its content', () {
    expect(DetailLayout(const Size(390, 844)).sidePadding, 35);
    expect(DetailLayout(const Size(390, 844)).headerHeight, 250);
    final wide = DetailLayout(const Size(1920, 1080));
    expect(1920 - wide.sidePadding * 2, 1160);
    expect(wide.headerHeight, lessThan(1080 * 0.6));
  });
}
