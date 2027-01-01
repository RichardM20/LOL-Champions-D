import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/presentation/widgets/scale_animation.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  static const double _maxImageSize = 512;

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    unawaited(GetIt.instance<SoundPlayer>().playBackgroundMusic());
    // Without internet the home page shows the error and lets the user retry.
    _timer = Timer(
      const Duration(milliseconds: 2000),
      // Takes the place of the splash in the history of the browser, so that
      // going back does not show it again.
      () => Router.neglect(context, () => context.go(AppRoutes.home)),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The image fills a phone, and keeps its own size on larger screens.
    final imageSize = min(
      _maxImageSize,
      MediaQuery.sizeOf(context).height * 0.6,
    );
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleAnimationWidget(
              widget: Image.asset(
                'assets/img/splash-icon.png',
                width: imageSize,
              ),
              duration: 1000,
            ),
            const ScaleAnimationWidget(
              widget: Text(
                'Developed by Rick Dev',
                style: TextStyle(fontFamily: FontFamilyApp.bold),
              ),
              duration: 1500,
            ),
          ],
        ),
      ),
    );
  }
}
