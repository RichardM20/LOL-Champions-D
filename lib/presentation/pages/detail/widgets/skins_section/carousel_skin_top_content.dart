import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/presentation/widgets/tap_target.dart';

import '../section_title.dart';

class SkinCarouselTopContent extends StatelessWidget {
  const SkinCarouselTopContent({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.pageCount,
  });

  static const _duration = Duration(milliseconds: 250);

  final PageController pageController;
  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SectionTitle('Skins'),
        Row(
          spacing: 24,
          children: [
            _NavigationArrow(
              label: 'Previous skin',
              icon: Icons.arrow_back_ios_new,
              isEnabled: currentPage > 0,
              onPressed:
                  () => pageController.previousPage(
                    duration: _duration,
                    curve: Curves.easeIn,
                  ),
            ),
            _NavigationArrow(
              label: 'Next skin',
              icon: Icons.arrow_forward_ios_sharp,
              isEnabled: currentPage < pageCount - 1,
              onPressed:
                  () => pageController.nextPage(
                    duration: _duration,
                    curve: Curves.linear,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NavigationArrow extends StatelessWidget {
  const _NavigationArrow({
    required this.label,
    required this.icon,
    required this.isEnabled,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TapTarget(
      label: label,
      onTap: isEnabled ? onPressed : null,
      child: Icon(
        icon,
        color: isEnabled ? ColorsApp.secondaryColor : Colors.grey,
      ),
    );
  }
}
