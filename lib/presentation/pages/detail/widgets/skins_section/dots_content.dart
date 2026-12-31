import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';

class DotsCarouselSkinContent extends StatelessWidget {
  const DotsCarouselSkinContent({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.5,
        child: Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (var index = 0; index < pageCount; index++)
              _CarouselDot(isActive: index == currentPage),
          ],
        ),
      ),
    );
  }
}

class _CarouselDot extends StatelessWidget {
  const _CarouselDot({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeIn,
      height: 10,
      width: 10,
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
        color:
            isActive
                ? ColorsApp.secondaryColor
                : const Color.fromARGB(255, 5, 47, 62),
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
