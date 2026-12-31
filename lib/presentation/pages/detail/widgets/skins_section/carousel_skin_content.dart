import 'package:flutter/material.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/presentation/widgets/network_image_view.dart';

import 'carousel_name_skin_content.dart';

class CarouselSkinContent extends StatelessWidget {
  const CarouselSkinContent({
    super.key,
    required this.skins,
    required this.pageController,
    required this.padEnds,
    required this.onPageChanged,
  });

  final List<Skin> skins;
  final PageController pageController;
  final bool padEnds;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        physics: const BouncingScrollPhysics(),
        onPageChanged: onPageChanged,
        controller: pageController,
        padEnds: padEnds,
        itemCount: skins.length,
        itemBuilder: (context, index) => _SkinCard(skin: skins[index]),
      ),
    );
  }
}

class _SkinCard extends StatelessWidget {
  const _SkinCard({required this.skin});

  final Skin skin;

  void _openFullScreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => _FullScreenImageView(imageUrl: skin.imageUrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: () => _openFullScreen(context),
            child: Hero(
              tag: skin.imageUrl,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: NetworkImageView(imageUrl: skin.imageUrl),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 50,
            right: 50,
            child: CarouselTextSkinNameContent(skinName: skin.name),
          ),
        ],
      ),
    );
  }
}

class _FullScreenImageView extends StatelessWidget {
  const _FullScreenImageView({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: Hero(
              tag: imageUrl,
              child: NetworkImageView(imageUrl: imageUrl),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
