import 'dart:math';

import 'package:flutter/widgets.dart';

// Sizes that depend on the space available. Every rule of the responsive design
// is here, so that the widgets only read the result.

/// A carousel that shows [visibleCards] at once. The number of cards grows
/// with the width in steps of half a card, so the gaps stay even and a small
/// resize does not rebuild the carousel.
class CarouselLayout {
  const CarouselLayout._({
    required this.visibleCards,
    required this.cardWidth,
    required this.cardHeight,
    required this.inactiveScale,
  });

  /// Champion cards of the home page.
  factory CarouselLayout.champions(double width) {
    const maxCardWidth = 340.0;
    const cardHeight = 450.0;
    if (width < _singleCardBelow) {
      return CarouselLayout._(
        visibleCards: 1,
        cardWidth: min(maxCardWidth, max(width - 20, 0)),
        cardHeight: cardHeight,
        inactiveScale: 1,
      );
    }
    final visible = _cardsIn(width, slot: 350);
    return CarouselLayout._(
      visibleCards: visible,
      cardWidth: min(maxCardWidth, width / visible - 24),
      cardHeight: cardHeight,
      inactiveScale: 0.82,
    );
  }

  /// Skins of the detail page, which are landscape images.
  factory CarouselLayout.skins(double width) {
    final visible = width < _singleCardBelow ? 1.0 : _cardsIn(width, slot: 380);
    final cardWidth = max(width / visible - skinGap, 0.0);
    return CarouselLayout._(
      visibleCards: visible,
      cardWidth: cardWidth,
      cardHeight: (cardWidth * 9 / 16).clamp(200, 260),
      inactiveScale: 1,
    );
  }

  static const double skinGap = 24;
  static const double _singleCardBelow = 500;

  static double _cardsIn(double width, {required double slot}) =>
      (width / slot * 2).round() / 2;

  final double visibleCards;
  final double cardWidth;
  final double cardHeight;

  /// Size of the cards that are not the current one.
  final double inactiveScale;

  double get viewportFraction => 1 / visibleCards;

  /// A single card is centered. Several start from the left edge.
  bool get isCentered => visibleCards == 1;
}

/// Header of the home page.
enum HomeLayout {
  /// Phones in landscape have no room for the title.
  compact(headerHeight: 112, searchHeight: 64, minContentTop: 0),

  /// Small phones, and most phones with the bars of the browser.
  short(headerHeight: 228, searchHeight: 84, minContentTop: 236),
  full(headerHeight: 250, searchHeight: 120, minContentTop: 258);

  const HomeLayout({
    required this.headerHeight,
    required this.searchHeight,
    required this.minContentTop,
  });

  factory HomeLayout.of(Size size) => switch (size.height) {
    < 500 => compact,
    < 760 => short,
    _ => full,
  };

  final double headerHeight;
  final double searchHeight;
  final double minContentTop;

  bool get hasTitle => this != compact;

  /// From this width the tabs fit without scrolling.
  static const double centeredTabsFrom = 600;
}

/// Detail page.
class DetailLayout {
  DetailLayout(Size size)
    : headerHeight = max(250, min(size.width * 0.38, size.height * 0.55)),
      sidePadding = max(35, (size.width - _maxContentWidth) / 2),
      hasTwoColumns = size.width >= 900;

  static const double _maxContentWidth = 1160;

  final double headerHeight;

  /// Keeps the texts from growing into very long lines on wide screens.
  final double sidePadding;
  final bool hasTwoColumns;
}
