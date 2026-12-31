import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/presentation/widgets/custom_button.dart';

class SliderButtonContent extends StatelessWidget {
  const SliderButtonContent({super.key, required this.championId});

  final String championId;

  @override
  Widget build(BuildContext context) {
    return CornerButton(
      onTap: () {
        unawaited(GetIt.instance<SoundPlayer>().playButtonSound());
        context.push(AppRoutes.detailOf(championId));
      },
    );
  }
}
