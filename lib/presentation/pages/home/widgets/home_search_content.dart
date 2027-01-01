import 'package:flutter/material.dart';
import 'package:lol_app/presentation/widgets/custom_button.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import 'search_field_content.dart';

class SearchChampionContent extends StatelessWidget {
  const SearchChampionContent({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationWidget(
      direction: AnimationDirection.top,
      duration: const Duration(milliseconds: 450),
      child: Center(
        heightFactor: 1,
        child: Container(
          height: height,
          constraints: const BoxConstraints(maxWidth: 600),
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const SearchFieldContent(),
              Align(
                alignment: Alignment.centerRight,
                child: CornerButton(
                  label: 'Search',
                  icon: const Icon(Icons.search),
                  height: 52,
                  decorated: false,
                  // The list is filtered while typing, so this only closes
                  // the keyboard.
                  onTap: () => FocusScope.of(context).unfocus(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
