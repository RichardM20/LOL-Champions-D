import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';

/// Difficulty levels shown to the user, from the 0 to 10 rating.
enum Difficulty {
  easy('Easy', 1, ColorsApp.secondaryColor),
  moderate('Moderate', 2, Colors.amber),
  hard('Hard', 3, Colors.red);

  const Difficulty(this.label, this.bars, this.color);

  factory Difficulty.fromRating(int rating) {
    if (rating <= 4) return easy;
    if (rating <= 7) return moderate;
    return hard;
  }

  final String label;

  /// How many of the three bars are lit.
  final int bars;
  final Color color;

  Color colorOfBar(int index) =>
      index < bars ? color : ColorsApp.secondaryColorDark;
}
